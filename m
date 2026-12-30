Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620797;
	b=lRguJbZl1bX4K5X5lHVv799RIZ3m170cZgC/SBHGleABlqZjBfVRnbSAFaC8U+aRbE/S
	 9NEZIeo8xxI6AWQjeZDpXkgN19F+bChZekk+2R3f+z+poAXZvx130su3qrf58EJFYEgQn
	 u+M8rjwvkE/egZEQQMtm5HlCloPEsnMTKnbN0julGmKD0d72gt55DsqFS6udS19u/IsKK
	 4jfiwz38rtDaHpWMdFtrh99Li2kmiZpt1A1MH+9Aby9yiMcWek5f1KXMcAEd8MT3mQA33
	 Day8ktKQrpt7mV18rBOFhmmXAkraN7GaSRJvJFw7D5YpQe8vTK7aGM9gEM9rhZikUGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D3ie510OrSBRsXZb9zlu3fZubxUlQGIV2F9tm9Q+3Cc=;
	b=YgKmYLsBmOzv78QakQOc7a0MX5QkknO2tmNorqKgohFnDFCIaqvliEDcaI1IUZ6Ph6nG
	 WIGHFf9vTaM6UCVGZYZXGcEkB3AmjCMRknX9O6n/XCzM8QOW6myFbFKBhThtbiAlLwWib
	 To/UQcpBKuNKhgtq5hBwek4oKt4slWfw3ahmkxHTvJ88Z7h+kbVbudmGxNHmNiVJ6uO3C
	 vKKJMBRIJutwiQ01DnHsapyTdzZRDHkvn+ZAPRK0EjSz3bqM2v/RoUY+4CjS7T9WKIak7
	 jWxJ0hb0cSOm5XoIU7VsFYiz/KAAxq8wdJq6+dyJLPmHBvbq/7iGF3Jrhko13PsN/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObuQHsge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20658606A683;
	Wed, 30 Dec 2026 08:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObuQHsge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 761511F000D9;
	Wed, 30 Dec 2026 08:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620796;
	bh=D3ie510OrSBRsXZb9zlu3fZubxUlQGIV2F9tm9Q+3Cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ObuQHsgeL6EoDK7EtepWZky0R8WPtl+T1OWJqZGTDK0YZYhj3NY0Ey26oEbj8piuo
	 YGOSyWOYh5y87VqvEtFk89JxiHcRFGTWPb2Ju7SXcyNrssVI7jxCWNBFoL5l8dmsPy
	 pN3ebLezrgIdffsbD3RBoEwaGdWPfAAtoWFmzKoPNJFQJAGUngrCAlqFOWeh3eE6p2
	 gO1W6pQ0Oav6uSL694jN1tByy6c48vljTtFOg/ua6TRJnoFGJ4N540cJfue+i6Iya4
	 ndQ0faPqnK2eOge/bUtC4VF6LTRR5bqurnuLuQODg7AXqBrojWoxrHIp6jTKnhCbrd
	 l9YGdcTY7WZlA==
Message-ID: <sashiko-outbox-292528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: mediatek: tungsten-smarc: add audio
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gary Bisson" <bisson.gary@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-mtkaudio-v2-3-ebe7539ac293@gmail.com>
References: <20261230-mtkaudio-v2-0-ebe7539ac293@gmail.com>
 <20261230-mtkaudio-v2-3-ebe7539ac293@gmail.com>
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
Date: Wed, 30 Dec 2026 08:53:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: mediatek: commit message wrongly claims to enable
  adsp
--

commit 54cbcd6d42774d53fd40a015a08792da1bac50d7
Author: Gary Bisson <bisson.gary@gmail.com>

arm64: dts: mediatek: tungsten-smarc: add audio support

This commit adds the sound card node and ETDM configuration for the
Tungsten510 and Tungsten700 SMARC modules, wiring up analog audio on the
WM8962 codec and HDMI audio output.

> Enable the adsp as the soundcard wouldn't probe without it.

[Severity: Low]
Is this sentence accurate for what the diff changes?  The &adsp node
already has status =3D "okay" in mt8390-tungsten-smarc.dtsi and is not
modified here; the patch only adds mediatek,adsp =3D <&adsp> to &sound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mtkaudio-v=
2-0-ebe7539ac293@gmail.com?part=3D3
