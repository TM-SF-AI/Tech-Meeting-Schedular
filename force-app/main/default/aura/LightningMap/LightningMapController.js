({
    doInit: function (component, event, helper) {
        var action = component.get("c.getLocation");
        action.setParams({ 
            recID :  component.get("v.recordId"),
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var apexresponse = response.getReturnValue();
                var city = apexresponse.City;
                var street = apexresponse.Street;
                var state = apexresponse.State;
                var country = apexresponse.Country;
              
                component.set('v.mapMarkersData', [
                    {
                        location: {
                            Street: street,
                            City: city,
                            State: state,
                            Country:country
                        },
                        title: street+', '+city,
                        description: ''
                    }
                ]);
            }
            else if (state === "INCOMPLETE") {
                // do something
            }
                else if (state === "ERROR") {
                    var errors = response.getError();
                    if (errors) {
                        if (errors[0] && errors[0].message) {
                            console.log("Error message: " + 
                                        errors[0].message);
                        }
                    } else {
                        console.log("Unknown error");
                    }
                }
        });
        $A.enqueueAction(action);
    }
})