package planning;

import modelling.*;
import java.util.*;

public interface Action{
    public boolean isApplicable(Map<Variable,Object> state);
    public Map<Variable,Object> successor(Map<Variable,Object> state);
    public Map<Variable,Object> getEffect();
    public Map<Variable,Object> getPrecondition();
    public int getCost();

    public default boolean isApplicable(Map<Variable,Object> state, Set<Constraint> constraints) {
        if (!isApplicable(state)) {
            return false;
        }

        if (constraints.isEmpty()) {
            return true;
        }

        Map<Variable,Object> next = successor(state);

        for (Constraint constraint : constraints) {
            if (!constraint.isSatisfiedBy(next)) {
                return false;
            }
        }

        return true;
    }

}