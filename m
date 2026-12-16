Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391650;
	b=aHDcjhMq+vmGoxc9goMUIm7zPxVM/+/cV+tDG6b1Zb5QQK58GxA2ZpTdPnKs2g7cB1Ey
	 cI5k5Dj9bmUsJj1boW9NNkbf8z+FppJp4GT8px4jaAIgDOB8LV8Y+Zlc3+D3yOKn82P7B
	 6azJCY2742LfJYdIvz4nLCnnAsiJAqCvRU7EdLh+0HFpgURs8QCVAocQXxiR92P6iVq0t
	 U2ZVGePb3zlkQUIgeu6joqWMOqRZ1Oj9O9/jCI0+sUdlcqOf1WPSJlKZVfGENXtNtnakT
	 blh0Mqk7fEFYNlztXK6tSWKmTaVcFkeofJaRY4o3iE/zzvDGE9bBn51m6HP5rSwlFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zwsVmxgEfV7g5QlsDlASlIxKq56QzPXgIDu/Z3n7ru0=;
	b=YglDdxTE3udQaCfrUjfvmDJKvIEiPkWbGSWC++SdJMc6o3kOXwaqma7t3SA0Z/tOHH56
	 5d9152YVqobvf9P4AB0USDrj9sd78xqQYyeQ7eV9dF2yhISr5UUAHjEb1ORzb9ohlgjx9
	 0mMY/FpF0Rgew0YXYBQ2RCo0550lgsi8hBbagd+b6Brv5em9wRFhlQ+NKDl0JA1hXqirt
	 zK6SETFabfNS8DZn8o2PUIDrrWPX7zqTToo/6R9LSBZ4AXYdOMl7OoMlN9fm6Vl4IaqT0
	 T+bdvc2K9t676upvnUTNFKG/ZfVlAtA+zQT/fZazYeW5j1sgtwqE6klCZDMttqpu4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcGN+FEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A808606A322
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcGN+FEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B851F00936;
	Wed, 16 Dec 2026 03:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391649;
	bh=zwsVmxgEfV7g5QlsDlASlIxKq56QzPXgIDu/Z3n7ru0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bcGN+FEhCMomcYs+t6hYyn2Wm6Uv5SZZtTNF/LzXC1/M6sh4dS+GpgAOgdpONYzxq
	 GCY5JnfGPe0rOaeFV+kmXDx3JzjeHF426wa5dT3GWh0WnDpghR/spMnrcI37H9wmgv
	 MuEBePKHrQp+c10tJOz1bmxa/SEKhSntDYCXVbD5NtloPETGen2FjHz5a2TPgVh0O1
	 qLP6yJQqY6asvWK+7UOw+cUaNUyepF7cfZpKiu8jsVzu7l7+ZjtIWM7eLWMgwF6Vtc
	 aPJbahYnD87iYmgxXQY03dy6aTmtGT3RVnMW05j/Rkn+cGKk0+x4nyKJ2EWTcM5Y5r
	 7tK8JffWYpdKg==
Message-ID: <sashiko-outbox-271974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/13] ALSA: jockey3: Add KUnit tests for the Ploytec
 codec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Frank van de Pol" <fvdpol@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261216031214.1454822-6-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
 <20261216031214.1454822-6-fvdpol@gmail.com>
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
Date: Wed, 16 Dec 2026 03:27:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: jockey3: missing trailing newline in Makefile
--

commit 6a9bbd38b470082f83e4e12dd208785bcce42016
Author: Frank van de Pol <fvdpol@gmail.com>

ALSA: jockey3: Add KUnit tests for the Ploytec codec

This commit adds KUnit tests and generated golden test vectors for the
Ploytec bit-plane encoder and decoder, linking the test object into the
snd-reloop-jockey3 module.

> diff --git a/sound/usb/jockey3/Makefile b/sound/usb/jockey3/Makefile
> index 0e81aea50f9ac..381f006134930 100644
> --- a/sound/usb/jockey3/Makefile
> +++ b/sound/usb/jockey3/Makefile
> @@ -1,3 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0
>  obj-$(CONFIG_SND_USB_JOCKEY3) +=3D snd-reloop-jockey3.o
>  snd-reloop-jockey3-y :=3D jockey3.o ploytec_proto.o ploytec_codec.o
> +
> +# The codec functions are not exported, so the KUnit tests are
> +# linked into the driver module rather than built as a separate test mod=
ule.
> +snd-reloop-jockey3-$(CONFIG_SND_USB_JOCKEY3_CODEC_KUNIT_TEST) +=3D ployt=
ec_codec_kunit.o
> \ No newline at end of file

[Severity: Low]
The added line in sound/usb/jockey3/Makefile is missing a trailing newline,
which triggers checkpatch warnings and causes noisy diff context on future
edits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031214.1454=
822-1-fvdpol@gmail.com?part=3D5
