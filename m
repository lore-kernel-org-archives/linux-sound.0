Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057872;
	b=DYQPw4QZ+v+KsEHiLMdjOgcCePTo1qG9t/wc1JzjxCS31OiCLSer+k/e4ewN6O0ynFwz
	 gxN1ZbcX12NWASbNdm/81yY4WqvARzdtBQEVyUbB3eibF+wioQ+KziBmUUfaQruSYVoL1
	 UaJB6lz6idjnCkEDXM36e0VydtbbiX516ux646ZOXqLlhe+3JAUgD9jWyekuUcBNOWGGx
	 I4DUJQYpHI+DZ20XCulLtkzZ38shK/j577hkwnxgAvhBJZEWuv+DKfDgqtRH0XXX7a6Jl
	 OJn/95PzFdJekhj7CCUV8RP3JKA5GRp3F60IeTjjbCd4yxdWKKeCg/BgDBG7PoY5qMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MGv2bUTxrD7pVHvloaSKCCRNn1TcAFbJAQHiMtZ3kew=;
	b=ma3rAQlO/g89xggbgDZGvUpz1TdLytfNn+TZhxvXBeQL6VBRHgEnDSZ5yY6cahW0BsSu
	 MuJwCzUXm3Sqbq+UyyJ8zgQkt8iBw5t9/XqDhqAro5GMxL0Cjh9I2hu/JjiNZY36EDww4
	 5K/RtpEIlhVgA1kyXCFclDx+G/BPG1TvfODcuBWFQmVywRSx5BGQ+6CJ0fJRTPe+2ClxT
	 cVl6sN3EByfDq2Vc5EjRf9BBZaGI9P97wqU83hRm9zX396XWpNElD6Xk3is1OVtGIdony
	 hBmsvjsckxM9qZoNBLYUyX66DUOhRr16xs4EVV28jNRPxk5g1ducyg8YyRFkoLo+msA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsxsnLcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE0C606A31C
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsxsnLcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A706E1F000C1;
	Mon, 30 Nov 2026 16:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057871;
	bh=MGv2bUTxrD7pVHvloaSKCCRNn1TcAFbJAQHiMtZ3kew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsxsnLcEgkdL9KyC7YDRxbVGQS3aWmoxnoziTNcKBtbobork5j3oYfXo+/woteto+
	 n5IE2vLlhQZ609LMNvT8LEukyyTyBCz75+ITQ77lQoCWyI5GuNb9/zTM3qmNuRe45Y
	 XvoOVtrpsZEDosZOVDHaGSX/xZYZSxdfTQSzhnYDehN5z6fX7LzfrWKkTf4Dm0CEJs
	 xVIFcpNmQCAq5hI25d0Y8FBZbRl28jFZyypluB/k9kMPXNg/Btd1GKqVeeH6GYB6YH
	 Ujxk3rp5WPZxxsbz0clYcj3kzUWZy5beO84t/ycWN/qtENL4oyvqVtO8YT1yYA8yh+
	 SUkIdmBFmPX6g==
Message-ID: <sashiko-outbox-241644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/21] ALSA: mixer_evo: Fix endianness of boolean
 inversion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130164428.2930348-3-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
 <20261130164428.2930348-3-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:57:51 +0000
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
- [Low] ALSA: mixer_evo: wrong function name in changelog and missing
  Fixes tag
--

commit bb30383a23098f7fa9f41905fd89266228ed9bd7
Author: Christian Ruppert <arc@gmx.li>

> ALSA: mixer_evo: Fix endianness of boolean inversion
>
> Bugfix: The optional inversion in snd_ctl_evo_boolean_get was in the
> wrong endianness domain (CPU).
> Move it to LE domain to make it work on all machines.
>
> Signed-off-by: Christian Ruppert <arc@gmx.li>
> Signed-off-by: Will Porter <mrwillporter@gmail.com>

[Severity: Low]
The changelog refers to snd_ctl_evo_boolean_get(), which already converts
the USB value with le32_to_cpu() before inverting, whereas the code modifies
snd_ctl_evo_boolean_set().

Also, since this fixes a bug on big-endian hosts, should it include a Fixes
tag?

  Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130164428.2930=
348-1-mrwillporter@gmail.com?part=3D2
