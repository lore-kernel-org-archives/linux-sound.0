Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613503;
	b=Uamwmn17b9zH5FTG3rnJbEdxHs/1ifoBSDsiccZzuuPBxLmsAuuDHDB5JSBvCLM9el1y
	 mQBOczXwXEbvEUrxHNt8C0WRtPOSvIagKYSu2haix4OLOeXSQgoiJtiwSkQ0mi/0DOF1o
	 lluurZZu7mH2m+bCsEfHVRtXstu1kiiTzAM4PelxilvoZfN3RE4qJPXgIztXwwdAsvGJO
	 3kldQMumnGdpsfRK8/2HuWMzcK0Qr2Cqu/eGjHxL8BsZz/l6PY4Bd9YEWAgNhtEB7YVdC
	 dvUIFmdQoC7xRawArwUnzanZGPugUV0Ky49I3obMfsKTDwGoNHD9Q5zKOSj2OmO3VaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dZ2FNPKETKhUJKxkRqTILpO6J6jkvSwA/kfB+PjurXo=;
	b=f9w8Q7Jg5NBP7lFMb3UxZXvaO3He4ERUrcd7Yl2bnYbooaR8gk4fl+OcDDHM1fZ+TOuf
	 BoycocSgQYcs6+IojKGPXwVm1KvymLvA2vueb5kkK5Cl/HIJS0AuHlqAR18Zv6bdndzzp
	 2DQec5yEnbR1r0RZSdiyo5lUTAaWYxb55y5WPusBpIXvYr9BvxRHtAh7dobFeWQ17LEh6
	 7FNdt3/LVm6dNhvDuUq4xV6CqtOdybqdP6nlJh+u43iUpZqBD5vuvrAApJuVBuSZ3cVDr
	 CyO0r/JILDbR5jCzUDdCGxCXIUDwBxcz5j3scl2s4xbk72Kh5TIW1/Pbl98civgBhZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAQZoEQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BA9606A31F;
	Wed, 30 Dec 2026 06:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAQZoEQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A221F000DA;
	Wed, 30 Dec 2026 06:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613502;
	bh=dZ2FNPKETKhUJKxkRqTILpO6J6jkvSwA/kfB+PjurXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SAQZoEQ1fdGSDGPmRNGQrgmsc3R+zsHvuP4TgodSioEtWGQmpY9Lu6EC1y4yqTPzA
	 zm4xHzv+jictoKfc65aKQseOsJjXGww+9iqDI8+QuetG3iNC7r2giIbrDLZMdLDiLZ
	 PkVWkO6D2cHWc71KpP/UFsuN9cJ4Ab55Hy11INmMZJCQX4fcvZ6HhgqyALbmwd7GIg
	 8tN1X+TToZw2e55wPNPnso6fPcC++6bpjF440FqfG7+gxiTAwGjgwPTmS0P9mprz+W
	 IsSZcCGOhWWQyXWcgGn0sCXtTjDKTwNhCJ/dd29HJuieya6oIuEbLLbCz14zXkJRS0
	 nh/az6sVwAJTQ==
Message-ID: <sashiko-outbox-292388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] PENDING: dt-bindings: sound: qcom,sm8250: add
 Talos Lyra EVK sound card
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karthik S" <karthik.s@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230064553.2583087-2-karthik.s@oss.qualcomm.com>
References: <20261230064553.2583087-1-karthik.s@oss.qualcomm.com>
 <20261230064553.2583087-2-karthik.s@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 06:51:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: sound: stray downstream PENDING prefix in commit
  subject
--

commit dde7cd1a6b3784cb33520d469cc56568f44a246c
Author: Karthik S <karthik.s@oss.qualcomm.com>

PENDING: dt-bindings: sound: qcom,sm8250: add Talos Lyra EVK sound card

This commit adds the qcom,talos-lyra-sndcard compatible string to the
qcom,sm8250 sound card Device Tree binding.

> PENDING: dt-bindings: sound: qcom,sm8250: add Talos Lyra EVK sound card

[Severity: Low]
Should the downstream PENDING: prefix be dropped from the subject line
before applying?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230064553.2583=
087-1-karthik.s@oss.qualcomm.com?part=3D1
