import Toybox.Application;
import Toybox.Lang;
import Toybox.Test;

//! Unit tests for what StatsStore keeps, over the simulator's own storage and
//! settings.

//! The last race's figures are not shown as this one's: with another bib set they
//! are not loaded, nor are those an older build kept without their address.
(:test)
function figuresAreLoadedForTheirOwnRaceAndBibAlone(logger as Test.Logger) as Boolean {
    Application.Properties.setValue(StatsStore.PROP_COMPETITION_ID, 259);
    Application.Properties.setValue(StatsStore.PROP_BIB, "1");
    StatsStore.save({ StatsStore.KEY_URL => StatsStore.buildRequestUrl(), "laps" => "3/10" });
    var own = StatsFormatter.valueFor(StatsStore.load(), "laps");

    Application.Properties.setValue(StatsStore.PROP_BIB, "2");
    var ofAnotherBib = StatsStore.load();

    Application.Properties.setValue(StatsStore.PROP_BIB, "1");
    Application.Properties.setValue(StatsStore.PROP_COMPETITION_ID, 260);
    var ofAnotherRace = StatsStore.load();

    StatsStore.save({ "laps" => "3/10" });
    return (
        own.equals("3/10") &&
        ofAnotherBib == null &&
        ofAnotherRace == null &&
        StatsStore.load() == null
    );
}
