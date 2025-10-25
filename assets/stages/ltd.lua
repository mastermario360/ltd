
function onCreate()

                makeAnimatedLuaSprite('bgalt','Stages/background alt', -1170,-190)
                addAnimationByPrefix('bgalt', 'idle', 'background alt loop', 24, true)  
                setScrollFactor('bgalt', 0.4, 0.4)
                scaleObject('bgalt', 1.6, 1.6);
	        addLuaSprite('bgalt', false)

                makeAnimatedLuaSprite('bgf','Stages/bg final', -600,-190)
                addAnimationByPrefix('bgf', 'idle', 'bg final loop', 24, true)  
                setScrollFactor('bgf', 0.4, 0.4)
                scaleObject('bgf', 1.3, 1.3);
	        addLuaSprite('bgf', false)
                setProperty('bgf.visible',false)


                makeLuaSprite('sky','Stages/sky', -500,-490)
                setScrollFactor('sky', 0.2, 0.2)
                scaleObject('sky', 1, 1);
	        addLuaSprite('sky', false)
                setProperty('sky.visible',false)

                makeLuaSprite('grass4','Stages/grass4', -500,-190)
                setScrollFactor('grass4', 0.7, 0.65)
	        addLuaSprite('grass4', false)
                setProperty('grass4.visible',false)

                makeLuaSprite('grass3','Stages/grass3', -500,-190)
                setScrollFactor('grass3', 0.9, 0.85)
	        addLuaSprite('grass3', false)
                setProperty('grass3.visible',false)

                makeLuaSprite('grass2','Stages/grass2', -500,-190)
                setScrollFactor('grass2', 1, 0.95)
	        addLuaSprite('grass2', false)
                setProperty('grass2.visible',false)


                makeLuaSprite('grass','Stages/grass', -270,-190)
                setScrollFactor('grass', 1, 0.95)
	        addLuaSprite('grass', false)
                setProperty('grass.visible',false)

                makeLuaSprite('bg','Stages/background', -1170,-190)
                setScrollFactor('bg', 0.4, 0.4)
	        addLuaSprite('bg', false)
                setProperty('bg.visible',false)

                makeAnimatedLuaSprite('bgvfx','Stages/bgvfx', -1170,-190)
                addAnimationByPrefix('bgvfx', 'idle', 'bgvfx loop', 24, true)  
                setScrollFactor('bgvfx', 0.5, 0.5)
                scaleObject('bgvfx', 1.5, 1.5);
	        addLuaSprite('bgvfx', false)
                setProperty('bgvfx.visible',false)

                makeLuaSprite('foreground', 'stages/overlay', -600,-250)
                setScrollFactor('foreground', 0.95, 0.95)
                scaleObject('foreground', 4, 1.5);
                setProperty('foreground.antialiasing', true);
	        addLuaSprite('foreground', true)

end

function onUpdatePost()

    P1Mult = getProperty('healthBar.x') + ((getProperty('healthBar.width') *        getProperty('healthBar.percent') * 0.01) + (150 * getProperty('iconP1.scale.x') - 150) / 2 - 26)

    P2Mult = getProperty('healthBar.x') + ((getProperty('healthBar.width') * getProperty('healthBar.percent') * 0.01) - (150 * getProperty('iconP2.scale.x')) / 2 - 26 * 2)

    setProperty('iconP1.x',P1Mult - 110)

    setProperty('iconP1.origin.x',240)

    setProperty('iconP1.flipX',true)

    setProperty('iconP2.x',P2Mult + 110)

    setProperty('iconP2.origin.x',-100)

    setProperty('iconP2.flipX',true)

    setProperty('healthBar.flipX',true)

end

function onStepHit()

if curStep == 587 or curStep  == 1869 then

            setProperty('bg.visible',false)
            setProperty('bgvfx.visible',false)
            setProperty('bgalt.visible',false)

            setProperty('sky.visible',true)
            setProperty('grass2.visible',true)
            setProperty('grass3.visible',true)
            setProperty('grass4.visible',true)
            setProperty('grass.visible',true)

       end

if curStep == 848 or curStep == 1999 then

            setProperty('sky.visible',false)
            setProperty('grass2.visible',false)
            setProperty('grass3.visible',false)
            setProperty('grass4.visible',false)
            setProperty('grass.visible',false)

            setProperty('bg.visible',true)
            setProperty('bgvfx.visible',true)

       end
if curStep == 2560 then
            setProperty('bg.visible',false)
            setProperty('bgvfx.visible',false)

            setProperty('bgf.visible',true)
       end
end