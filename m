Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057660;
	b=hCmhN8Hh9fzmAt0bfa9evuAIC9LJ7WP/bxR19ILANsONArLSWf3LRpbu4TOdvK8Rjl7Y
	 /AnS/58RgQD4XZoyYFdk8k7DKa/hJMDmdVVFhaL7Vs34p4Maf8uQo7/4i3LkYvFniFx1G
	 5vmFL3lzNxjtVWPNnpBRX7m8ybfoWcNzyNQHwk9WiEtt5jkdE9uIGwNFL0PAkSL13/imu
	 gbrqC9f3D8e2dHbcCV8XoxVmb77iAg2/e5TxBTV5FJDwB5J+mcFu2i7U/5uXfeRUN8pUj
	 dYrCpHtgsDk40bhdY06ky4rL99uqX5KLc9Iw3xj0xuPbuza/SpCtsa17GXHNsCFkc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9dpvqPrtGGAEu44bIVbLt1hRagUNAoY8h4sWe13AOos=;
	b=qnW54dN93IP4Be3W9PEVdB1d2tFRGejNL5wIq69Ap1yfa2bf5JsRlYS8ISmC37BajXno
	 THcZj78zvHftCNYsCaD+lCBCG+x1tg/YS+3cv1+SyQ5li3lAXRZvevJrLIp10nhBSgdTk
	 uTpq2feUuB/Xkn+ZHUwhooqws/FH0ukQHjdEfNVWxS6iV/1CG/zENY6yZnrRNMoPmVq/K
	 yVVTXZmKnFlil6Q2DOaGLwypR11wQssr4VFM5cvCOZsyxSFfnBezM9yGgAsPVg8fra3AT
	 MMl/ojJl9jddgt+461PtzISCPEBDWCHdmQJshIAw3irqFK+eQJl5k0qa+jH34jWei+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kXw/RHrT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47513606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXw/RHrT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049BC1F00897;
	Mon, 30 Nov 2026 16:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057660;
	bh=9dpvqPrtGGAEu44bIVbLt1hRagUNAoY8h4sWe13AOos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kXw/RHrT1i7n0eEydOnnHL/O08jrdBxEmma/O5sPEI1jSg7/700NgRVemeEF/lyZE
	 2gY7ebmcWTV/yJEMqeE+jiNhX9TP61RwySlcBOaXK1cEX71zDu1Ux5GFQLChQTyA5s
	 RnrQEX6F06dOMLC5/d1kf5jNzsk+PhmW9FQu+HtLHmJcUCbTr41HpVE1Y0BjyQv2Vk
	 RLjK6QrVYisYqyjjRtgxamJFGVugLKd4IW/uHYrQxiL/YztljjjS12oZWqUakjbaj9
	 m8EnYfLQrJ3+xYQMOUQaG1OH072IRO9GN0MGtHXoyVSlMywzVk0cWq4Hw2AZs3+2Pu
	 VBNLZfyX0ComQ==
Message-ID: <sashiko-outbox-241625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/21] ALSA: mixer_evo: Add missing snd_usb_lock
 calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130164428.2930348-5-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
 <20261130164428.2930348-5-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:54:19 +0000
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
- [Low] ALSA: usb-audio: missing Fixes trailer for commit 025877a3833d
--

commit 28204a18a7a1540499b9ffcd6726527a1714297c
Author: Christian Ruppert <arc@gmx.li>

> ALSA: mixer_evo: Add missing snd_usb_lock calls
>
> Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.
>
> Signed-off-by: Christian Ruppert <arc@gmx.li>
> Signed-off-by: Will Porter <mrwillporter@gmail.com>

[Severity: Low]
Since this fixes the missing snd_usb_lock_shutdown() guards in the EVO
mixer callbacks, should the commit message include:

  Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130164428.2930=
348-1-mrwillporter@gmail.com?part=3D4
