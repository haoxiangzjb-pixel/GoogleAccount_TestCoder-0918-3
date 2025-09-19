// PlayerInputHandler.h
// Header file for the Player Input Handler class

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * Player input handler class that manages player input in the game
 */
UCLASS()
class MYUNREALPROJECT_API APlayerInputHandler : public APlayerController
{
    GENERATED_BODY()

public:
    // Constructor
    APlayerInputHandler();

    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupInputComponent() override;

protected:
    // Input functions
    UFUNCTION()
    void MoveForward(float Value);

    UFUNCTION()
    void MoveRight(float Value);

    UFUNCTION()
    void Turn(float Rate);

    UFUNCTION()
    void LookUp(float Rate);

    UFUNCTION()
    void Jump();

    UFUNCTION()
    void StopJumping();

private:
    // Reference to the controlled character
    ACharacter* ControlledCharacter;

    // Movement parameters
    float MoveForwardValue;
    float MoveRightValue;
};