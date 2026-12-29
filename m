Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547861;
	b=TPx4IL/g4yGROjQ9i6V1PFVm7k1On4rEhhwWvrUOjRoeMRcU0sPr7iR/UpaekoAYvRpf
	 u/oAsfeoSOQmatTw8fMkXu6GT/9chSirJDSr3/dGCYS4zcJ58Z59c9QiyXuOjVd+SBL4h
	 ljscEsHZzmC0htCN8MppQ4HzWzSX49S2suvd8y5ji6UathtxLIcQFWUpm3q4TWD2vfYc0
	 ecmSAr9yUEbk8lgYVx50nB4XXrOMMQiXyFlTlmkEvuIdcfxCdt4iVc1T29nOPolPFCgB0
	 kT7VXpNeMPg/drYRLyvksEhaOEWo87IFY7GROMIup95MPtPEKl36ixyvnXyl0hY0I5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547861;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mj5n/j/U3B3QebFO3WI2HMgtTfHP/JwAzv6AKLeWAw8=;
	b=l917r8NFxFi0BgemvG9oB7dIYsFx6yojGnyURUSsRovzdAz51VaYMwCAeTzlfVO7UTGt
	 C7lv/Me0s4h0tcOXc8kuO1aREabGwjDsuj1V7Q8nHqPPaO4WnTSZDcRDaSEBDFAUt0O62
	 3DSk6+fc+YE9MnHcwO5cHio7u8epxzcE8L6vy6cIcPDgG8shUZE+d1I5HW4sTwqw6ppRN
	 9rtNuipYE5Vex+j0FvAQq6P49q5+7k81i2l9kQhEjkEpcixEtSEmEcg6ivcnYSfo05GMA
	 Qtvv7EcZUkApMUvKxoKKM8K5AbMXnZEMfr+j5oGVM/JDTaFV1N+1o1lhfnZOQ+YQhFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O50AxQbY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E8F606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 12:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O50AxQbY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731E11F000D9;
	Tue, 29 Dec 2026 12:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547860;
	bh=mj5n/j/U3B3QebFO3WI2HMgtTfHP/JwAzv6AKLeWAw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O50AxQbYv4+YbVD9MqiyCayKfaQe1Q0foG5jNbT5z4qG1ipxqHtQVhtDMwUuFURcl
	 gmmEgyLLkIjMGR9u0NJ6Nj7BCgpcrcuHA5EY7xuf2O5JOy67PL3t1irfONp08klQ3j
	 z1QqcDPX/h56Ok0BidI5qb0662X3b+N7mG8FFQdXV028gnq2ILg0WObzYlOQB+uap5
	 B5JwxiKI/nJdqsu1oc8lUpguMJ/leOD/e92loEltBnhqCE0fj/qB0/zfXKkJG1RpZ9
	 pgNFllA1IkPerf3dHm6Yzg2g/PBZ4AeYGYj92a5WeIujufITNfDWMfww9nOgIgx+3G
	 3FNDx382js5tg==
Message-ID: <sashiko-outbox-291522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ALSA: usb-audio: Move the Sennheiser PC 8 onto the
 shared PC 8 map
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261229-pc8-db-range-and-names-v1-2-b26e6309ad32@pengutronix.de>
References: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
 <20261229-pc8-db-range-and-names-v1-2-b26e6309ad32@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 12:37:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: usb-audio: missing Fixes trailer for commit ab2165e2e6ed
--

commit 0516cf14f7141b4c46ac6c7b0f0a7d739f07fec8
Author: Oleksij Rempel <o.rempel@pengutronix.de>

> ALSA: usb-audio: Move the Sennheiser PC 8 onto the shared PC 8 map
>
> Point the Sennheiser PC 8 (1395:0025) at pc8_map and drop its own. It is
> the same headset as the EPOS PC 8 USB, and feature unit 9 answers GET_MIN
> and GET_MAX with the same values on both.
>
> Its own map declares -95 dB to 0 dB for unit 9. It was added by
> commit ab2165e2e6ed ("ALSA: usb-audio: Add dB range mapping for Sennheiser
> Communications Headset PC 8") to stop the negative maximum from making
> userspace discard the dB scale. The bug report it links says the -9500
> came from the product sheet's 95 dB - the headphones' sound pressure
> level, not a range of the volume control.
>
> The lowest setting is silent here too, measured beside the EPOS on one
> bench with the same reference microphone, so the shared map's min_mute
> flag fits: the declared range becomes -33 dB to 0 dB with setting 0
> marked mute.
>
> Userspace that picks a level by percentage lands lower than before. At 28%
> of the control's travel it now reaches the muted setting, where the old
> range put it at setting 25; a level saved under the old range converts
> once, and alsactl then records the new description.
>
> Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>

[Severity: Low]
This fixes the wrong dB range mapping for the Sennheiser PC 8.  Should this
include:

  Fixes: ab2165e2e6ed ("ALSA: usb-audio: Add dB range mapping for Sennheise=
r Communications Headset PC 8")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-pc8-db-ran=
ge-and-names-v1-0-b26e6309ad32@pengutronix.de?part=3D2
