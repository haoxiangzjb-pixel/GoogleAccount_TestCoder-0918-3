// yLO9UWflFKOH.h
// Player Input Handler for Unreal Engine
// This class handles player input for movement and actions

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "yLO9UWflFKOH.generated.h"

UCLASS()
class AyLO9UWflFKOH : public ACharacter
{
	GENERATED_BODY()

public:
	// Sets default values for this character's properties
	AyLO9UWflFKOH();

	// Base turn rate, in deg/sec. Other scaling may affect final turn rate.
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = Camera)
	float BaseTurnRate;

	// Base lookup rate, in deg/sec. Other scaling may affect final lookup rate.
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = Camera)
	float BaseLookUpRate;

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void Tick(float DeltaTime) override;

	// Called to bind functionality to input
	virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

	// Handles input for moving forward and backward
	UFUNCTION()
	void MoveForward(float Value);

	// Handles input for moving right and left
	UFUNCTION()
	void MoveRight(float Value);

	// Handles input for turning (yaw)
	UFUNCTION()
	void Turn(float Rate);

	// Handles input for looking up and down (pitch)
	UFUNCTION()
	void LookUp(float Rate);
};