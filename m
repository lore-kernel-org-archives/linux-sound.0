Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576286;
	b=P6q9ZUrMsnmzDWn2L/vUZYdAGbJCOd/7+kbZDmsyGXiKAk65Blr3DES5Y//KboQlABz+
	 RGLEq5ZxeuUPeEjyv1A0yg8qKBDeKXQfBRX9FEz7FAI62LcTfLFYY0Fcw9PGG5mXleOUB
	 luvzTF7OAwGkraxQW5+j0gxEdhkIZRI/mP1r4WDCt66bcbGgUoVKE1Chnvn7BCZY6NuwF
	 OnhuxJj6UEws12PQhZVDHN/LJuPH775ynEXNR8wqdpvVmLi89VU2KuS5o/aNqrUeQzRtp
	 PpqjtPnk5XipaYu7/MjrSydwdI+SWPOsDGOgb6W+0D3osyrgE05L8Q/ATRfWFmlYdQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=32LfXauhgHAarSfLozg8CTMel23MNSXoVNtsoZX6Xw4=;
	b=k1qRcNPLoE9OK9J5ni7rgtKHY7MzH/rU3ZCl/3G/TCBOa+FYQ/VeLHfXCcAselV94136
	 6OLxa5+pWrF7EQGJanreKkYLAWQGfFHx+q5EFEKCI2MvTBae0UURYCEG/AVvi5eqDXBps
	 3N7y8GAXnsObr4MryX9zTA8xtAflfUxMNraorsZMyzLM+S2TuMgtLPPGm01zx5NTtYXtj
	 UY8uYmoF988HKFqMzJsv3P08SzghbEvyzk8P8Ud0Q/6rmoE5hsgN/8UyuxaJqDmOQCUFQ
	 YdndLAKNgc+3CjjANxOQM91vNZ1ClGUufFAh9Qa5qYtKwuslaAA3CRtt1sEse3N95CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XubuZtj0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE2360A2606
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XubuZtj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9261F00A20;
	Sun,  6 Dec 2026 16:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576285;
	bh=32LfXauhgHAarSfLozg8CTMel23MNSXoVNtsoZX6Xw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XubuZtj0nf2UJy0e2RPaPicFfr33oo6Xe6+IBWZ3dOkOTJ0tzGMpZ0nvRvMFWt1P/
	 QOenHqG+gUvASC8QYpxhnC5q9AJSd7JqQSNeRtmYf3SPo7A7gpVXAZ/qCjs4f2q4Ke
	 250bZvBO+vzUlYJsApUFeYr3ipQI5NE8iUhTVw59t4yU36PhMLUg1QT5xI4q8Cq2Bw
	 BglZt2a4n1uU3/UQW0s0UlSUusLjZhpVQqIHpdrraDvNriqB94KGwnxNjEbyk/+Fg1
	 kAYXvqZZnUtBmsIdtfY+GfUJtXX3iQDWQupAFjcjYVVpTtszGQcXn0YaVr3lN737iY
	 BpmYedHUd1jYQ==
Message-ID: <sashiko-outbox-252577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/21] ALSA: mixer_evo: Add missing snd_usb_lock
 calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-5-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-5-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:58:05 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: mixer_evo: commit message omits why snd_usb_lock is needed
--

commit ede9e4a385aa845cdf64ba16d8f4b54da4d03dbf
Author: Christian Ruppert <arc@gmx.li>

> ALSA: mixer_evo: Add missing snd_usb_lock calls
>
> Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.
>
> Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
> Signed-off-by: Christian Ruppert <arc@gmx.li>
> [will: add Fixes]
> Signed-off-by: Will Porter <mrwillporter@gmail.com>

[Severity: Low]
Could the commit message explain why CLASS(snd_usb_lock, pm) is needed
here rather than just restating what the patch does?

Without the shutdown and runtime PM guard, the USB control transfers in
the four kcontrol callbacks can race with device disconnect and run
while the device is autosuspended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D4
