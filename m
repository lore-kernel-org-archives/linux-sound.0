Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755033;
	b=uwCRYhV1bv2bzWsQ0LGn88fN0UHjch22QaVX0G18ivfj0NEHxMrynnKaloYiBQYQ/FDr
	 zFWwTXb0BOl00+4k4q/00Obtc2KEQVJPntkQwOc41JcNnPjTTOBm9DNNx1G9pRa7fBVnx
	 HNoZvxTwLkYduwX7TXYw1o0dAbzW4f1geHdIWJ4/Bxng2rKhsA05H3Wy8wTs823tSFiHd
	 lNfSgqt6a6OIdwoWHoo1pSDvhmK3su0+Yh6MVhMk8N4adXNgjTwV9DGo98FVn+0APlGx3
	 2KWdnrvju4hlQhG5XxTxm6KH+gMzzHbED8LyGp5jIGHIv14mpKqCuL7DxnbwSzvjQHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755033;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Ul8auP/4dqlUV/8IyAMrknvXg9nWaomyvg+QfOHj5Es=;
	b=oLGyTYPqR7PI1EIZCKsiuzAKGJ0SHFnTPwGxEbQ8Uy8s+hnqHKw6jhqPUlKdhwH+tkMD
	 +GIbztnaf5a6TtdReBkIB4+OZvUckg8jB8ctmOxqpXfyibEwVPY1/VGPk1/QFxhI2oPAR
	 IV43ACMWqdnceVIg31NUD3zLTRcDEix2Iy4qoHeNNxsboVx5GhM4Um6bBKc5vGTTj8qis
	 jIuwVEJMXVedJ+DtyoilnmTmcIQmlNz26i8eordo//fqXACRQtfzJHl8rjiwDUpVK6ZD+
	 6fApwzc1+5MEwtNrmi6QxP4O0gw0yBpIL3aMKh8gwflH4Ir1oB0sM/a2YZe2iAiD8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHFrJgz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855DC606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 18:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHFrJgz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A731F00936;
	Tue,  8 Dec 2026 18:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755033;
	bh=Ul8auP/4dqlUV/8IyAMrknvXg9nWaomyvg+QfOHj5Es=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GHFrJgz+hg/MU6TSGAXhH0exDlY+hyBgYdraDNSYXnvVeTqbwd96+v3ocDRdc5z+T
	 rXPocirQSBmMTx/hvdN5kHvbCdxbfJVMOmMBMYI0PaI22ENc7k3giK1LxtkrE63BI9
	 iyeDItvryVzJDGE6xySt5dhRj6hSnMcotpOitya4dhA6QJsazPTwvsl/yRCFZk0zXY
	 vDaAfORkwQ0VyGxYn46DCxfJF4COsvwn8JtgEwqnHO6E+DL67cM/slRLD8riSzYOi/
	 pw9t32qLMoNDkPNx1mLw579TESPJErIjdglqB7FU7+s+JmzDXgi5MXoqvHzeFJQ1SP
	 +mlC//1mPw/AA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 15315198003A;
	Tue,  8 Dec 2026 13:37:11 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Tue, 08 Dec 2026 13:37:11 -0500
X-ME-Sender: <xms:VU4YawuR7aC__W2_Kc9sjRpsM4b6UDXJSIHQZqcc3_ZW04E6DrdmIA>
    <xme:VU4Ya4R3KRHu2yhMXdJg7G7BUJvt5aPQujpcLHRf5bWgbnSrOpNrL7duz1LqiVT3k
    FVK0yTfnK9PnCMgtNWeJuldUjzGg_hJAQHQ2Al1_VkUEo2XyxyGqLI>
X-ME-Proxy-Cause: dmFkZTF++/x+pCOn+JnRs6XtQ19Ha3qNmMHmmxx5X2FcKkrzKAuOeLK11cP6nrmnM+VLRm
    jjyaStZSx910vkD7aWJfgsK8DkPsx5rpoXD8HU/q+L7qKaqyC0Jm+OCB4DKxsA4YDS3c/G
    y+PwAiu0AWzTRzb7C8Iz6Qqubr+3hsjBOHAfTHuczKZeYDzAHEOr4pV6Zc5SP9m8X4NpzC
    WgT6RnuTE2YzUsubND/U+wB0UNCMlCmrvXsdJhBmsIVt9qCzIfmL16dRYwWF28Sp6SZ31o
    +Kt8S2yjQxyTuBqWOZ+RTbcK8rE9AepnN18RWHrfrj3j5aJ18LEM5qeDxOKR9q9lhYOeaO
    P5DY6S+KuszjPnROYtafcqNWtEoOh8Ojl+gFy2Deh3iHF8pkTzGbs+LkNHbsGqIPaA6wI3
    shhigNjhfz8xdoTCbp7uoUFc5g3sB41ZSekzW+JZdIieD89lqwabsrRALWvdSAhZuw/SgY
    YzsBmxxbwNU/yaUhYf+pMwtupqMLkhBNoDX7thgcmPqygC7dr2T4LDt0GVUp2qSb4IfZDW
    AGtmvCIfPRmkKM/hMtkLWu5IIRhEQhm0n/cf5C49W8UeHF2Zzp1YJtZRSsRNfG6ADEsG7G
    +zIQDZZjmT9g5dcOgq9ShVV8hYrvUImvG9FieGkpK0yhIOO7HQogamTnhkFA
X-ME-Proxy: <xmx:V04Ya6aVlLAFQXmnqKyXg7njuTtLPYXVPuhoCI-qajbkoj7UeA3oEg>
    <xmx:V04Ya0RXIAHxavbdrA_WQmBomTdnI_fut5tAHSL-SJ9nZ7-zSuqnAA>
    <xmx:V04Yax7Bbf6bn32OAu4LbKTeEan56zbWjoYLIxKswHKFaOYFBRztzw>
    <xmx:V04Ya5w3t2mqLLJhB0PMWqDBVTsapC6AafWfBnfjqPpJjUXrrgqgcg>
    <xmx:V04YawSW9418H-j0ONU_HDvoRCa27vS2Oeab-H-iU6v-1D4jN7iROKqR>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B5CB32F8005A; Tue,  8 Dec 2026 13:37:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: As3XXBsMaui7
Date: Tue, 08 Dec 2026 19:36:32 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Takashi Iwai" <tiwai@suse.de>
Cc: "Jaroslav Kysela" <perex@perex.cz>, linux-sound@vger.kernel.org
Message-Id: <3c23a2cb-3f58-4a64-b3f8-daa34870ff47@app.fastmail.com>
In-Reply-To: <87ecbrdcmd.wl-tiwai@suse.de>
References: <99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com>
 <875wx5qf4s.wl-tiwai@suse.de>
 <1145d89e-7378-4640-a002-42241e19d796@app.fastmail.com>
 <87ecbrdcmd.wl-tiwai@suse.de>
Subject: Re: ALSA: pcm: should post_reset call .ack?
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Takashi,

On Tue, Dec 8, 2026, at 16:18, Takashi Iwai wrote:
> On Mon, 07 Dec 2026 21:13:42 +0100,

<snip>

>> That's roughly what RAD1 v3 does at the moment: snd_rad1_pcm_ioctl()
>> calls snd_pcm_lib_ioctl() and then resyncs its indirect state to
>> hw_ptr on SNDRV_PCM_IOCTL1_RESET. If I read the core right, there is
>> still a small window, though. The ioctl runs from do_reset, and the
>> stream lock is dropped before post_reset moves appl_ptr. A .pointer
>> call in between, from RAD1's poll timer or a period interrupt in other
>> drivers, goes through snd_pcm_indirect_playback_pointer(), which calls
>> .ack against the old appl_ptr, so frames the reset meant to drop could
>> be queued again.
>> 
>> Calling .ack from snd_pcm_post_reset() would close that for every
>> driver with an .ack. If that sounds OK to you, I'm happy to send it as
>> a patch, but please tell me if I'm missing something.
>
> As there aren't much users of this method, we can change semantics
> slightly, too.  For example, we can move the update of appl_ptr into
> snd_pcm_do_reset() instead of post and/or make the behavior dependent
> on the return value from IOCTL1_RESET if appl_ptr is modified there.

Thanks, the return value variant looks like the better fit to me.

Moving the assignment into snd_pcm_do_reset() alone would still leave
a gap: IOCTL1_RESET runs before do_reset takes the stream lock, so a
.pointer call between the driver's resync and that lock still sees the
old appl_ptr.

With the return value, a driver could set appl_ptr to hw_ptr itself in
IOCTL1_RESET, under the same stream lock as its own resync, and return
1 so that the core leaves appl_ptr alone. The in-tree IOCTL1_RESET
handlers all return 0, so nothing changes for them.

If that sounds OK to you, I'll send the core change together with the
RAD1 driver using it.


Thanks,
Imre
