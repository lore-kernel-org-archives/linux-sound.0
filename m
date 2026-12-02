Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218091;
	b=3HIWEQGa5tqpXsIWAyNTyMnul4lvtAeWYRe885B4NGw1rmDneTqd6R5W7xvZOv4uwhRN
	 KTggzTPlDIEbC608az56b0mjfkFZl55N6xCBhVVfYVdBYKiMUdxCxNK4LZ+wdPXPps3RM
	 S3keZiXPSywYcqmHLrwh79Gf/WoyNJ4XeHRsuo0S4C2ITs5MeVnvpxVL0zlBwCKAEr6wJ
	 pZBTspqkKqSZ07M9MqQ4B6KW/PLhbsKVsGmmCl+uJ3jou0D+/FqrSZw+T7/ZzXAQdCYCr
	 oupJWgdo43NmceLhIlf/HJYjChf957DaFdFP//lCb1CLm9D2b23flzAoIxHWhGrbv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yDQu//WXrpluTutJB5hb3bKE9rVmdF0OtM8ksrfLMCs=;
	b=OCej2Kj+kI24oem3J5s3qGM+7Zv7jG6gD9oP5+eCCVgpC/fbk8/pPDVMBtCy2laDvJC8
	 12vC2vY/KLLNut+EPnyUFF0A8swiZfBm7Gnf/9crv0/GZ9lPDkUoXqGBADFUAb6q1f4My
	 8TpF1ce5n3ZMbcfisZlWpz1w3DIM44VP1VUBGWwE5SEydMM8INOFVc6WVglkogz8lZjsW
	 pWdGOl8whQkklddC2QzPTxt8CpvlG+aGNqsBACToD1A7d4RTbUIVYmNbYrGkglgTliEaP
	 GuYJYTooL3QKnb/oHouu/h7/qWD+eerIeU/HOubRilLPuWnI0kguRz3QoGTQVOK2RMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZoZZL+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADD0606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 13:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZoZZL+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947F41F00893;
	Wed,  2 Dec 2026 13:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218090;
	bh=yDQu//WXrpluTutJB5hb3bKE9rVmdF0OtM8ksrfLMCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UZoZZL+LMVHOYFVxSAoOSZWBSjex195ZyxhIje9IkuxY5daGR5eueGCVKYpn+EeJu
	 OkM3eDNncneH7jr/rh/bZPrvue/TeJ3/rK7awdO77U2K3igPnDH7ajZ4tP3vQc1M/Z
	 jAI1KbCEWuhvOjz6FtpFdZwNhjmGFA4DGNbenzYL9bPSXV4FC6S3ZKWtIBDxd3fdGk
	 B4bRwoRBbQAvvtV1Im38mnCBkRrFeKOPyGZPix9msEkUw/dvwn/ApJGVpA0MpRHM8r
	 T5yDAZMRC14znL+zCtXLqUvoREvFai3TRp8bUKbqvy+bP2qAGhPznrZhs8gl3HK7Rl
	 k6Q2jroMbnWQQ==
Message-ID: <sashiko-outbox-245878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sreeraj S Kurup" <sreekuttan2156239@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
References: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:28:10 +0000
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
- [Low] ALSA: hda: cix-ipbloq: missing Fixes trailer for
  cix_ipbloq_hda_init() fix
--

commit 06df60c32a7943b308849faac449633659db5056
Author: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

> ALSA: hda: cix-ipbloq: Fix shortname truncation warning
>
> The shortname truncation check uses '>' instead of '>=3D'.
>
> When the source string length exactly matches the destination
> buffer size, strscpy() truncates the string, but the warning
> is not printed.
>
> Use '>=3D' to correctly detect this truncation case.
>
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[Severity: Low]
Since this fixes the off-by-one truncation check in cix_ipbloq_hda_init(),
should the commit message include a Fixes tag?

  Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202132227.2781=
-1-sreekuttan2156239@gmail.com?part=3D1
