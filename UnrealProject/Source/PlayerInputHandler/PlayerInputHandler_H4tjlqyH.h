// PlayerInputHandler_H4tjlqyH.h
#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler_H4tjlqyH.generated.h"

/**
 * Player input handler class that manages player input bindings and actions
 */
UCLASS()
class PLAYERINPUTHANDLER_API APlayerInputHandler_H4tjlqyH : public APlayerController
{
	GENERATED_BODY()

public:
	// Constructor
	APlayerInputHandler_H4tjlqyH();

protected:
	// Called when the game starts or when spawned
	virtual void BeginPlay() override;

	// Called to bind functionality to input
	virtual void SetupInputComponent() override;

public:
	// Called every frame
	virtual void Tick(float DeltaTime) override;

private:
	// Input action bindings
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
};