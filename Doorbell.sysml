package Doorbell
import SysML::Blocks::*;
import SysML::Ports::*;
import SysML::Flows::*;
import SysML::Requirements::*;
import SysML::Constraints::*;
package Doorbell-System {
    block Doorbell {
        part Button: Button;
        part Chime: Chime;
        part PowerSupply: PowerSupply;
        
        flowport ButtonPress: in ButtonPressFlowPort;
        flowport ChimeSound: out ChimeSoundFlowPort;
        
        constraint DoorbellOperation {
        description = "When the button is pressed, the chime sounds.";
        }
    }
    
    block Button {
        flowport ButtonPressFlowPort: out ButtonPressFlowPort;
    }
    
    block Chime {
        flowport ChimeSoundFlowPort: in ChimeSoundFlowPort;
    }
    
    block PowerSupply {
        // Power supply details can be added here
    }
    
    flowport ButtonPressFlowPort {
        direction = out;
        type = Boolean;
    }
    
    flowport ChimeSoundFlowPort {
        direction = in;
        type = String;
    }
    
}
