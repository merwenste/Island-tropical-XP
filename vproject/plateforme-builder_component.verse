using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /UnrealEngine.com/BasicShapes }
using { /Verse.org/SceneGraph }

# Main component to create pillar and platforms
platform_builder_component := class<public>:
    # Number of platforms to create
    var PlatformCount : int = 50

    # Called when the component begins simulation
    OnBeginSimulation<public>():void =
        # Create central pillar
        CreateCentralPillar()

        # Create platforms
        CreatePlatforms()

    # Creates the central pillar
    CreateCentralPillar():void =
        # Create pillar entity
        PillarEntity := entity{}
        if (SimEntity := PillarEntity.GetSimulationEntity[]):
            SimEntity.AddEntities(array{PillarEntity})

            # Add cylinder component
            PillarEntity.AddComponents(array{cylinder_component{Entity := PillarEntity}})
            
            # Precompute transform components to avoid repeated construction
            PillarTranslation := (/Verse.org/SpatialMath:)vector3{X := 0.0, Y := 0.0, Z := 1200.0}
            PillarRotation := (/Verse.org/SpatialMath:)MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)
            PillarScale := (/Verse.org/SpatialMath:)vector3{X := 5.0, Y := 5.0, Z := 200.0}

            # Set transform
            PillarEntity.SetGlobalTransform(
                (/Verse.org/SpatialMath:)transform{
                    Translation := PillarTranslation
                    Rotation := PillarRotation
                    Scale := PillarScale
                }
            )

    # Creates the platforms
    CreatePlatforms():void =
        # Avoid creating platforms when count is non-positive
        if (PlatformCount <= 0):
            return

        MaxPlatforms := 1000
        Count := PlatformCount
        if (Count > MaxPlatforms):
            Count := MaxPlatforms

        PlatformEntity := entity{}
        if (SimEntity := PlatformEntity.GetSimulationEntity[]):
            # Precompute constants used inside loop
            ZeroRotation := (/Verse.org/SpatialMath:)MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)
            PlatformScale := (/Verse.org/SpatialMath:)vector3{X := 4.0, Y := 4.0, Z := 0.5}
            StartX := 15.0
            Spacing := 100.0
            PlatformZ := 500.0

            for (Index := 0..Count - 1):
                NewPlatformEntity := entity{}
                SimEntity.AddEntities(array{NewPlatformEntity})

                # Add cube component
                NewPlatformEntity.AddComponents(array{cube_component{Entity := NewPlatformEntity}})
                
                # Calculate position
                PosX := StartX + ((Index * 1.0) * Spacing)
                NewPlatformEntity.SetGlobalTransform(
                    (/Verse.org/SpatialMath:)transform{
                        Translation := (/Verse.org/SpatialMath:)vector3{X := PosX, Y := 0.0, Z := PlatformZ}
                        Rotation := ZeroRotation
                        Scale := PlatformScale
                    }
                )
                