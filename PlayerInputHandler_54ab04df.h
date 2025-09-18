// PlayerInputHandler_54ab04df.h
// A Unreal Engine class for handling player input

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "PlayerInputHandler_54ab04df.generated.h"

UCLASS()
class APlayerInputHandler : public ACharacter
{
    GENERATED_BODY()

public:
    // Sets default values for this character
    APlayerInputHandler();

    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

    // Movement functions
    void MoveForward(float Value);
    void MoveRight(float Value);
    
    // Rotation functions
    void Turn(float Rate);
    void LookUp(float Rate);
    
    // Action functions
    void Jump() override;
    void StopJumping() override;
    void ToggleCrouch();
    void StartSprint();
    void StopSprint();

    // Base turn rates
    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Camera")
    float BaseTurnRate = 45.0f;

    UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Camera")
    float BaseLookUpRate = 45.0f;

    // Movement speeds
    UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Movement")
    float WalkSpeed = 600.0f;

    UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Movement")
    float SprintSpeed = 900.0f;
};