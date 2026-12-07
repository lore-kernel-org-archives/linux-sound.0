Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666951;
	b=5UgMSjnlEuvPUt6R00zr5rC0AAOqDTHCsnmJSD1nbpw4ZR6EYSLBevXJACgpF9gF37fm
	 RWe3/735Aq/Q46SKbf7LjaQNCEN1a0bORC3TJBxVSErWxD7KNH450tHpr7BROF8B23Uv/
	 vJ2VHVNE1jTUuBmmtHQMrmXrZ2KEt+/UL86gm/kK1TyzlzLeMopvRZ3ci4ww0P0mFC283
	 AFZsKQ2SGM+R6a/jS2l9gLiRLKkXScC2JT4B8isKiX1W0idx67zwix5712kchmxgELK2I
	 Az/vH/k4QE4dlHRntYSiv62c9q6e7ai06fxb6d+R/YwBmgcSudwaDoTre3TekT1MMgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666951;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=raU3wZAI92l0+wuiDecN5k0eah8LVqWPqY6nLipspU8=;
	b=ddVZOzj39FW5B/4veZutyCkq5QegZlYGBjW3L8twhm97gDabMYajxUcogK1G3cWuQJUq
	 EAeW/RtXJV6FkaFNTiWuXwM4hSI+Ry5idcal7hWLEThWrT46c79AzW8uko02pzXESd7S8
	 QkzTXYGBVHy8pOITANcAhbRPaRwaAqQ9ONidh+vtrIsHSb7n2QlAcmi0dTdwM6R7eUXvS
	 QnseHBI4Ys+0w0qzBxw/sRXkSbEYj665dRAqJrHHl3Zs/bLzbo7vDxgYVYbEhyCHfW1m7
	 UaXo8ZxYGbE/mEnwJZa2yLhogXEvief5I4haAs86WGk99zmzqY/tUqKQRoza9k5vvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qu05SMaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56B2606A330;
	Mon,  7 Dec 2026 18:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qu05SMaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758211F00A10;
	Mon,  7 Dec 2026 18:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666951;
	bh=raU3wZAI92l0+wuiDecN5k0eah8LVqWPqY6nLipspU8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Qu05SMaTXArMiDyEI52u6z1l7pKgzuqLrfvMWTfdLGMe8lIc0PHcd92uxcCJMnDLK
	 VH4kaZJr4scPHBobkR62Cqr3zOODgiIVDWcNeA8B2xb0EG83CazCq+cr7ljqH9wOzM
	 v6dtUMf2A003qllUm+ynDSHgC9h/97VwcTIecIYdx0Rl8idarWnZHerAaPtVywcLVL
	 c4mCdFwVKsAkxPzl9iTsvl07hEefdT/iuhaHQeqtjJ1fNb5Y1IMyy43BstACHVINJc
	 QrRxyjHhmGMJm6G6gnXgSkpsMzH/uD6TWOoc008mAnReszD7mRw/cnhuSp7bRxC+1d
	 KbjdhuS43Xgyg==
Message-ID: <04a48b59-07e3-41e5-8070-71b5e3f12acb@kernel.org>
Date: Mon, 7 Dec 2026 19:09:07 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] ASoC: arizona: Disable jack detection when the
 component is removed
To: Wong Steve <shyckless@gmail.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, ckeepax@opensource.cirrus.com,
 perex@perex.cz, patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, tiwai@suse.com
References: <20261207-arizona-jack-remove-v2-0-1b6e02205b07@gmail.com>
 <20261207-arizona-jack-remove-v2-2-1b6e02205b07@gmail.com>
 <41f98fca-a732-40f6-8018-5c3eaedd114a@kernel.org>
 <CA+X8SdiA91br9WSj7GxGbZ69SCcS=mnA4jBrBHw4BDcJ_jPt2w@mail.gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CA+X8SdiA91br9WSj7GxGbZ69SCcS=mnA4jBrBHw4BDcJ_jPt2w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 7-Dec-26 16:17, Wong Steve wrote:
>> So it seems that the correct fix would be to add such exit callbacks
>   > to all sound/soc/intel/boards/*.c drivers missing this.
>   >
>   > Calling arizona_jack_set_jack(component, NULL, NULL); from the codec
>   > drivers is NOT the correct thing todo here. Instead the drivers calling
>   > snd_soc_component_set_jack(component, foo, NULL); in the first place
>   > should be the one doing the cleanup.
> 
>   Thanks, that makes sense. v3 will drop the codec changes and add an
>   exit callback to bytcr_wm5102 instead.

Thank you.

>   I went through sound/soc/intel/boards/*.c: the other drivers already
>   clear the jack, in an exit callback or in their remove function. Besides
>   bytcr_wm5102, only bytcht_cx2072x never does. Its jack is static, and
>   cx2072x_set_jack(NULL) only disables detection without removing the
>   jack GPIO it added, so I left it out. I can add an exit callback there
>   too if you want.

Please check again, some machine drivers call:

	snd_soc_component_set_jack(component, NULL, NULL);

on suspend and then call:

	snd_soc_component_set_jack(component, &priv->jack, NULL);

again on resume. So these have a:

	snd_soc_component_set_jack(component, NULL, NULL);

call but only on suspend not on exit! One example of this is:

sound/soc/intel/boards/bytcht_es8316.c

manually checking I found the following machine drivers which need
a fix to add an exit handler null-ing the jack:

sound/soc/intel/boards/bytcht_cx2072x.c
sound/soc/intel/boards/bytcht_es8316.c
sound/soc/intel/boards/bytcr_rt5640.c

If you can provide fixes for all 3 that would be great.

>   v3 keeps 1/2, since set_jack(NULL) goes through
>   arizona_jack_disable_jack_detect(). It also fixes two problems Sashiko
>   found in it: the HPDET IRQ is now freed last, so no new measurement can
>   start while disabling, and the HPDET status latched while the IRQ is
>   masked is cleared.

Ack.

Thanks & Regards,

Hans




> Hans de Goede <hansg@kernel.org> 于2026年12月7日周一 22:42写道：
>>
>> Hi,
>>
>> On 7-Dec-26 14:54, Suyuan Wang via B4 Relay wrote:
>>> From: Suyuan Wang <stevewong@hust.edu.cn>
>>>
>>> The wm5102, wm5110, wm8997 and wm8998 codecs start jack detection when
>>> the machine driver calls snd_soc_component_set_jack().
>>> arizona_jack_enable_jack_detect() then requests the jack, MICDET and
>>> HPDET interrupts of the arizona MFD with the codec's struct arizona_priv
>>> as the cookie, and keeps the snd_soc_jack pointer in info->jack. Only
>>> set_jack(NULL) frees these interrupts and cancels the detection works.
>>>
>>> Nothing calls set_jack(NULL) on teardown. The component_remove
>>> callbacks don't, and neither does bytcr_wm5102, the only machine driver
>>> that sets a jack on these codecs. The interrupts belong to the MFD, so
>>> they stay registered after the card or the codec goes away:
>>>
>>> - When the card is unbound, the snd_soc_jack in the machine driver's
>>>   private data is freed, but jack detection stays active and can still
>>>   report events to it.
>>> - When the codec is unbound, its private data, which contains struct
>>>   arizona_priv, is freed while the interrupts still use it as cookie.
>>>
>>> A later headphone plug or unplug can then run the handlers, or the
>>> works they queue, on freed memory.
>>>
>>> Before commit 37dbabf14ff6 ("ASoC: arizona: Make the wm5102, wm5110,
>>> wm8997 and wm8998 drivers use the new jack library"), jack detection
>>> was done by the extcon-arizona driver, which freed these interrupts and
>>> cancelled the works in its own remove callback.
>>>
>>> Disable jack detection in the component_remove callbacks. The component
>>> is removed both when the card and when the codec is unbound, and
>>> disabling does nothing if no jack is set. When the card is bound again,
>>> the machine driver sets the jack again.
>>>
>>> The codecs register their component with devm, so on codec unbind
>>> their platform remove callback runs before the component is removed,
>>> and puts the micd-pol GPIO that the jack handlers still use. Register
>>> the component explicitly instead, and unregister it first in the
>>> platform remove callback. Card and codec unbind then both stop jack
>>> detection through component_remove, serialized by the ASoC core, before
>>> the codec releases anything else.
>>>
>>> Found with a static analysis tool and checked by hand.
>>>
>>> Fixes: 37dbabf14ff6 ("ASoC: arizona: Make the wm5102, wm5110, wm8997 and wm8998 drivers use the new jack library")
>>> Cc: stable@vger.kernel.org
>>> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
>>> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
>>> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
>>
>> Since it is sound/soc/intel/boards/bytcr_wm5102.c which calls
>>
>>         snd_soc_component_set_jack(component, &priv->jack, NULL);
>>
>> from byt_wm5102_init() it should also call:
>>
>>         snd_soc_component_set_jack(component, NULL, NULL);
>>
>> from an exit callback matching the init callback.
>>
>> The reason why it does not is because I'm pretty sure that the
>> soc core code used to call snd_soc_component_set_jack(component, NULL, NULL);
>> on component remove / teardown itself in the past so various machine
>> drivers did not bother with explicitly calling this.
>>
>> If you look at all the machine drivers calling set_jack() in:
>>
>> sound/soc/intel/boards/*.c
>>
>> then you will see this pattern over and over.
>>
>> I see in the newer drivers in sound/soc/intel/avs/boards/*.c
>>
>> that they all define exit callbacks calling:
>>
>>         snd_soc_component_set_jack(component, NULL, NULL);
>>
>> So it seems that the correct fix would be to add such exit callbacks
>> to all sound/soc/intel/boards/*.c drivers missing this.
>>
>> Calling arizona_jack_set_jack(component, NULL, NULL); from the codec
>> drivers is NOT the correct thing todo here. Instead the drivers calling
>> snd_soc_component_set_jack(component, foo, NULL); in the first place
>> should be the one doing the cleanup.
>>
>> NACK since this is not the correct fix.
>>
>> Regards,
>>
>> Hans
>>
>>
>>
>>
>>
>>> ---
>>> Compile tested on x86_64 (W=1, no new warnings). I don't have hardware
>>> with these codecs.
>>> ---
>>>  sound/soc/codecs/wm5102.c | 12 ++++++++----
>>>  sound/soc/codecs/wm5110.c | 12 ++++++++----
>>>  sound/soc/codecs/wm8997.c | 12 ++++++++----
>>>  sound/soc/codecs/wm8998.c | 12 ++++++++----
>>>  4 files changed, 32 insertions(+), 16 deletions(-)
>>>
>>> diff --git a/sound/soc/codecs/wm5102.c b/sound/soc/codecs/wm5102.c
>>> index b52f1d30c3c0..38156a511f38 100644
>>> --- a/sound/soc/codecs/wm5102.c
>>> +++ b/sound/soc/codecs/wm5102.c
>>> @@ -1982,6 +1982,8 @@ static void wm5102_component_remove(struct snd_soc_component *component)
>>>  {
>>>       struct wm5102_priv *priv = snd_soc_component_get_drvdata(component);
>>>
>>> +     arizona_jack_set_jack(component, NULL, NULL);
>>> +
>>>       wm_adsp2_component_remove(&priv->core.adsp[0], component);
>>>
>>>       priv->core.arizona->dapm = NULL;
>>> @@ -2117,10 +2119,10 @@ static int wm5102_probe(struct platform_device *pdev)
>>>       if (ret < 0)
>>>               goto err_dsp_irq;
>>>
>>> -     ret = devm_snd_soc_register_component(&pdev->dev,
>>> -                                           &soc_component_dev_wm5102,
>>> -                                           wm5102_dai,
>>> -                                           ARRAY_SIZE(wm5102_dai));
>>> +     ret = snd_soc_register_component(&pdev->dev,
>>> +                                      &soc_component_dev_wm5102,
>>> +                                      wm5102_dai,
>>> +                                      ARRAY_SIZE(wm5102_dai));
>>>       if (ret < 0) {
>>>               dev_err(&pdev->dev, "Failed to register component: %d\n", ret);
>>>               goto err_spk_irqs;
>>> @@ -2145,6 +2147,8 @@ static void wm5102_remove(struct platform_device *pdev)
>>>       struct wm5102_priv *wm5102 = platform_get_drvdata(pdev);
>>>       struct arizona *arizona = wm5102->core.arizona;
>>>
>>> +     snd_soc_unregister_component(&pdev->dev);
>>> +
>>>       pm_runtime_disable(&pdev->dev);
>>>
>>>       wm_adsp2_remove(&wm5102->core.adsp[0]);
>>> diff --git a/sound/soc/codecs/wm5110.c b/sound/soc/codecs/wm5110.c
>>> index 34a6ef555530..55f887eb33e5 100644
>>> --- a/sound/soc/codecs/wm5110.c
>>> +++ b/sound/soc/codecs/wm5110.c
>>> @@ -2340,6 +2340,8 @@ static void wm5110_component_remove(struct snd_soc_component *component)
>>>       struct wm5110_priv *priv = snd_soc_component_get_drvdata(component);
>>>       int i;
>>>
>>> +     arizona_jack_set_jack(component, NULL, NULL);
>>> +
>>>       for (i = 0; i < WM5110_NUM_ADSP; ++i)
>>>               wm_adsp2_component_remove(&priv->core.adsp[i], component);
>>>
>>> @@ -2480,10 +2482,10 @@ static int wm5110_probe(struct platform_device *pdev)
>>>       if (ret < 0)
>>>               goto err_dsp_irq;
>>>
>>> -     ret = devm_snd_soc_register_component(&pdev->dev,
>>> -                                           &soc_component_dev_wm5110,
>>> -                                           wm5110_dai,
>>> -                                           ARRAY_SIZE(wm5110_dai));
>>> +     ret = snd_soc_register_component(&pdev->dev,
>>> +                                      &soc_component_dev_wm5110,
>>> +                                      wm5110_dai,
>>> +                                      ARRAY_SIZE(wm5110_dai));
>>>       if (ret < 0) {
>>>               dev_err(&pdev->dev, "Failed to register component: %d\n", ret);
>>>               goto err_spk_irqs;
>>> @@ -2509,6 +2511,8 @@ static void wm5110_remove(struct platform_device *pdev)
>>>       struct arizona *arizona = wm5110->core.arizona;
>>>       int i;
>>>
>>> +     snd_soc_unregister_component(&pdev->dev);
>>> +
>>>       pm_runtime_disable(&pdev->dev);
>>>
>>>       for (i = 0; i < WM5110_NUM_ADSP; i++)
>>> diff --git a/sound/soc/codecs/wm8997.c b/sound/soc/codecs/wm8997.c
>>> index f4608c1f16bb..f497011c86cd 100644
>>> --- a/sound/soc/codecs/wm8997.c
>>> +++ b/sound/soc/codecs/wm8997.c
>>> @@ -1077,6 +1077,8 @@ static void wm8997_component_remove(struct snd_soc_component *component)
>>>  {
>>>       struct wm8997_priv *priv = snd_soc_component_get_drvdata(component);
>>>
>>> +     arizona_jack_set_jack(component, NULL, NULL);
>>> +
>>>       priv->core.arizona->dapm = NULL;
>>>  }
>>>
>>> @@ -1166,10 +1168,10 @@ static int wm8997_probe(struct platform_device *pdev)
>>>       if (ret < 0)
>>>               goto err_jack_codec_dev;
>>>
>>> -     ret = devm_snd_soc_register_component(&pdev->dev,
>>> -                                           &soc_component_dev_wm8997,
>>> -                                           wm8997_dai,
>>> -                                           ARRAY_SIZE(wm8997_dai));
>>> +     ret = snd_soc_register_component(&pdev->dev,
>>> +                                      &soc_component_dev_wm8997,
>>> +                                      wm8997_dai,
>>> +                                      ARRAY_SIZE(wm8997_dai));
>>>       if (ret < 0) {
>>>               dev_err(&pdev->dev, "Failed to register component: %d\n", ret);
>>>               goto err_spk_irqs;
>>> @@ -1191,6 +1193,8 @@ static void wm8997_remove(struct platform_device *pdev)
>>>       struct wm8997_priv *wm8997 = platform_get_drvdata(pdev);
>>>       struct arizona *arizona = wm8997->core.arizona;
>>>
>>> +     snd_soc_unregister_component(&pdev->dev);
>>> +
>>>       pm_runtime_disable(&pdev->dev);
>>>
>>>       arizona_free_spk_irqs(arizona);
>>> diff --git a/sound/soc/codecs/wm8998.c b/sound/soc/codecs/wm8998.c
>>> index 9eb82d46346c..758f50ae145c 100644
>>> --- a/sound/soc/codecs/wm8998.c
>>> +++ b/sound/soc/codecs/wm8998.c
>>> @@ -1301,6 +1301,8 @@ static void wm8998_component_remove(struct snd_soc_component *component)
>>>  {
>>>       struct wm8998_priv *priv = snd_soc_component_get_drvdata(component);
>>>
>>> +     arizona_jack_set_jack(component, NULL, NULL);
>>> +
>>>       priv->core.arizona->dapm = NULL;
>>>  }
>>>
>>> @@ -1382,10 +1384,10 @@ static int wm8998_probe(struct platform_device *pdev)
>>>       if (ret < 0)
>>>               goto err_pm_disable;
>>>
>>> -     ret = devm_snd_soc_register_component(&pdev->dev,
>>> -                                           &soc_component_dev_wm8998,
>>> -                                           wm8998_dai,
>>> -                                           ARRAY_SIZE(wm8998_dai));
>>> +     ret = snd_soc_register_component(&pdev->dev,
>>> +                                      &soc_component_dev_wm8998,
>>> +                                      wm8998_dai,
>>> +                                      ARRAY_SIZE(wm8998_dai));
>>>       if (ret < 0) {
>>>               dev_err(&pdev->dev, "Failed to register component: %d\n", ret);
>>>               goto err_spk_irqs;
>>> @@ -1407,6 +1409,8 @@ static void wm8998_remove(struct platform_device *pdev)
>>>       struct wm8998_priv *wm8998 = platform_get_drvdata(pdev);
>>>       struct arizona *arizona = wm8998->core.arizona;
>>>
>>> +     snd_soc_unregister_component(&pdev->dev);
>>> +
>>>       pm_runtime_disable(&pdev->dev);
>>>
>>>       arizona_free_spk_irqs(arizona);
>>>
>>

