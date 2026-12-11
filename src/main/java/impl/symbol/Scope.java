package impl.symbol;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

public class Scope {
    protected final Map<String, Symbol> symbols = new LinkedHashMap<>();
    private final Scope parent;

    public Scope(Scope parent) { this.parent = parent; }
    public Scope getParent() { return parent; }
    public Collection<Symbol> getLocalSymbols() {
        return Collections.unmodifiableCollection(symbols.values());
    }

    // Check only this scope; shadowing in child scopes is allowed.
    public boolean define(Symbol symbol) {
        return symbols.putIfAbsent(symbol.getName(), symbol) == null;
    }

    // Look up only in this scope.
    public Symbol resolveLocal(String name) {
        return symbols.get(name);
    }

    // Search this scope, then parent scopes.
    public Symbol resolve(String name) {
        Symbol symbol = resolveLocal(name);
        if (symbol != null) return symbol;
        return parent == null ? null : parent.resolve(name);
    }
}
