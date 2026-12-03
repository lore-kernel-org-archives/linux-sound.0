Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=135.181.6.248
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300564;
	b=dfUaH5239/WoJFybYXDIMMut4++dws6rKCMQS21jKa14zPcNWXIlog8MXDUcoHaEmR3I
	 phaTTn0wqjY+1iaBJXMnu74BGYuQ8G/5ZXavZhM+hRaG5w0qyXlgDmdKlXpzoe3ImOqbq
	 TeiTCnUDig9L9CNpZBl+PXuv/GalyFjX+wfcA8tlTc0aJjDAOnGzdGZJu1D/Eii3spKqW
	 PfannLu5WlJ+6e7GsweWnCbAXkYHNjvUqkL7yhx3agZMNRTPkO5csD+dDmdRlDmOAqhJj
	 +nm2XpO7Sd+AkgzATEylN0zWx2TxEuwG5q9yPrkUKdV0DknyFvkIwE3MLnabfV/t5kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300564;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 From:Subject:To:Cc:Content-Language:Autocrypt:Content-Type:
	 Content-Transfer-Encoding;
	bh=ianQqJRNQIrtJvLIvi8Tk5Fek8pvO1oIfFqLkt8yLXM=;
	b=MRL5dMYsjBFNHs5Qe66nFapHwK9CmeTuoLThSf+rF5xw1VRm+IIKT0u6HT0wZ8x6ldOc
	 hkk+oqHuDwoDTb380JovqKPO8jTczAJmw7+xOYC/NIFfc7c2EyLSXY9qFKpvTiraP31zD
	 hPe7JFoSbJKPZ7HEcq02Sk+yk11hrjgNELBVxL5VicB9YBfE/p256ccLL7EKJpBcv2ds7
	 XLE+Ej9PJ1Mu5HjNGvagX161buzsIRHAydJE1BNn+joHkAGuoAsh8I6HyMLFjT8g7jdNo
	 5BBIz9acffjhBMbofN857WaMe0S9Ma9wyjJNHPVzboQBwWEtfKhLMCY927fJCl0TdNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=murena.io;
	spf=pass smtp.mailfrom=murena.io;
	dkim=pass header.d=murena.io header.i=@murena.io header.a=rsa-sha256 header.s=mail2 header.b=FcE1YWw0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=135.181.6.248
Received: from mail2.ecloud.global (mail2.ecloud.global [135.181.6.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0A6606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0A6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=murena.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=murena.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=murena.io header.i=@murena.io header.a=rsa-sha256 header.s=mail2 header.b=FcE1YWw0
Received: from authenticated-user (mail2.ecloud.global [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail2.ecloud.global (Postfix) with ESMTPSA id A2A1E72135D;
	Thu, 03 Dec 2026 12:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=murena.io; s=mail2;
	t=1796300561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:autocrypt:autocrypt;
	bh=ianQqJRNQIrtJvLIvi8Tk5Fek8pvO1oIfFqLkt8yLXM=;
	b=FcE1YWw0hhXHLECO577MfbZ5mfmhYynTD4/ebtvkvs5HCycdJ3IVr2y64ZuvysS/hW7cNX
	CdFcOXDMsLik9OT/99lGHRNg/Kvqt+VrG8ydEMFi2HGWAIADVjtj03LMLolRRPAwX9Pdrn
	6BJTp2OXU/OkiQDWgUcSj3Fr+tnr5as=
ARC-Seal: i=1; a=rsa-sha256; d=murena.io; s=mail2; cv=none; t=1796300561;
	b=IGHtBbQradCpHF45R5tfU7176YjWCE/sRyIKRZvm+J4xWTsunwRTyqpHtI+Kk3szrh/qJ4
	3Pro9kKrtZstWdLsym/D2dzhDETd1g+U93rOj7nmvivKzqfa9wrTtgaQP2Ae+XsHIsUWZ1
	IUoE4NDT6MGwwQE3+FUxn3ugOwQpq9Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=murena.io;
	s=mail2; t=1796300561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:autocrypt:autocrypt;
	bh=ianQqJRNQIrtJvLIvi8Tk5Fek8pvO1oIfFqLkt8yLXM=;
	b=itXHIkts38Wp65FA/THmWrLTFZENbB3JQMnPJXTiJuKCnxvAkn+ploRnILcc2j9sGFC04b
	0LtS47ILtB6dKyB/P/FAztfl5taBXXtz0yVpZuxUNDLP7RLfOQrhCsU5P/hjeRJwiQzuts
	RwVluXm6rpei9MaDe8xJHfcbJB7kugk=
ARC-Authentication-Results: i=1;
	mail2.ecloud.global;
	auth=pass smtp.mailfrom=jluetkens@murena.io
Message-ID: <2c93df83-06d2-40ed-8158-20a8ecf95fc5@murena.io>
Date: Thu, 3 Dec 2026 13:22:40 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jasper <jluetkens@murena.io>
Subject: =?UTF-8?Q?ALSA=3A_hda/conexant=3A_Huawei_MateBook_X_Pro_2021_=28CX1?=
 =?UTF-8?Q?1880=29_=E2=80=93_internal_woofers_controlled_by_headphone_DAC?=
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.de
Content-Language: de-DE
Autocrypt: addr=jluetkens@murena.io; keydata=
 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
 3uPao/AnKSKBvNGL2A==
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Takashi, hi all,

I've been looking into an audio issue on my Huawei MateBook X Pro 2021 
and initially reported my findings in the ALSA UCM repository. As this 
appears to be a codec driver issue rather than a UCM problem, I was 
pointed towards this mailing list.

*Hardware:*

  *

    DMI: HUAWEI MACHD-WXX9, M1010

  *

    Board: MACHD-WXX9-PCB-B1

  *

    Codec: Conexant CX11880 (0x14f11f86)

  *

    Codec subsystem ID: 0x1e83323f

  *

    Driver: sof-hda-dsp

  *

    SOF topology: sof-hda-generic-2ch.tplg

  *

    Distribution: CachyOS / Arch Linux

*What I found:*

After testing the ALSA mixer controls individually, I found that the 
internal four-speaker system behaves somewhat unexpectedly:

  *

    Speaker Playback Volume/Switch controls the internal tweeters.

  *

    Headphone Playback Volume/Switch controls the internal woofers.

  *

    Master volume affects the tweeters but not the woofers.

  *

    There is no Bass Speaker control.

As a result, the generic UCM configuration effectively switches off the 
internal woofers whenever headphones are unplugged. What's particularly 
interesting is that the speakers still work, just without their entire 
low-frequency range. This makes the issue quite easy to mistake for poor 
speaker quality.

*What works so far:*

I've been able to work around both issues locally:

  *

    Enabling both Speaker and Headphone Playback Switch in the UCM
    Speaker EnableSequence restores all four internal speakers.

  *

    Setting api.alsa.soft-mixer = true in WirePlumber allows me to
    control the overall volume without changing the balance between the
    tweeters and woofers.

Both workarounds have been tested on the actual hardware and work reliably.

I've documented the investigation, including the hardware diagnostics 
and configuration changes, here:

https://github.com/alsa-project/alsa-ucm-conf/issues/853 
<https://github.com/alsa-project/alsa-ucm-conf/issues/853>

The full ALSA information dump is available here:

https://github.com/user-attachments/files/31352502/alsa-info-matebook-x-pro-2021.txt 
<https://github.com/user-attachments/files/31352502/alsa-info-matebook-x-pro-2021.txt>

While looking into possible solutions, I came across 
CXT_FIXUP_MATEBOOK14_SN6140 in the Conexant driver, which seems to 
address a similar shared-DAC routing and muting issue on another Huawei 
model.

This made me wonder whether a machine-specific codec fixup might also be 
the right approach for the MACHD-WXX9.

I'd be very interested to hear your thoughts on this. Since I have the 
hardware at hand, I'd be more than happy to run further diagnostics, 
test patches or contribute in whatever way would be helpful in getting 
this properly resolved.

Thanks for your time and for all the work that goes into maintaining 
Linux audio!

Best regards,
Jasper


