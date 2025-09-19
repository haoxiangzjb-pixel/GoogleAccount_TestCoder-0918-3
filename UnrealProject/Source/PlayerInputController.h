// PlayerInputController.h
// Header file for the player input controller class

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputController.generated.h"

/**
 * Custom player controller class for handling input
 */
UCLASS()
class APlayerInputController : public APlayerController
{
    GENERATED_BODY()

public:
    // Constructor
    APlayerInputController();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

public:
    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Setup input bindings
    void SetupInput();

    // Input action handlers
    UFUNCTION()
    void JumpPressed();

    UFUNCTION()
    void JumpReleased();

    // Input axis handlers
    UFUNCTION()
    void MoveForward(float Value);

    UFUNCTION()
    void MoveRight(float Value);

    UFUNCTION()
    void Turn(float Value);

    UFUNCTION()
    void LookUp(float Value);
};