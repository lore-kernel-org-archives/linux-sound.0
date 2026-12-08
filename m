Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796768746;
	b=YPHKgMHZULmtrZqfWzgN22Hw1c3ZMRFKhEkiFAA4+YS34P3fxOrBzCYz1JBCsF3I2PDU
	 BS7zOgf3d+B7Dzh69nR3tqWNuKpiue+NMF6K34YXGru55+/B0TZ2el7WdeVfxMPcDiCs5
	 w4kQMtzAqTcJCRauqXFHwBIEuYkTVNrSvvFSjmzTZQjwf1tereWQOqCyFf8f/cuEpgjp8
	 9wADIR1AmF/Gjt+A74h2AirNP7fW5ZDhgY2I8hDopoiw68QsE5uz9TtDjEyxacAHBJKk8
	 L5nUyvOriwa+uQBuqDqWG/8WFhFaXwWuUTY3lBp2l50kXHOGckjCgfl5A9hFGgP1BYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xfl/CQ8Ziuh9waEQeiIa30FSVoSCD4PE6nxu1Kzsbvc=;
	b=NU3YkMdaYBayjebkWriRPjYeOcnFU88l+1OPlSlV2pmX6FCZhiar7GElAr+d/r7FnEOZ
	 2jHRcswu/LR3cTnH6w4X5WbcH22PR/cUZ47fe/u8LZ3XQJA157V2YbFmxe8mHjlI5+kSX
	 CWQEFQHtW/2oY1Yu6mkvO+0Vz6QMoU264hfav/3to+MgGEN8P51q5RdJK/OOQW8G1xyvK
	 EoKM9NGaguuYU+ACoC2wsLvCZLLE7OK1TD+yTm9UEf5NkY32hzKDaBe4zT4v6HHJ2mBbT
	 b2r45GoALmxh9CtF9ARQln8dF8BCUtY+zEJGicwQoKWisbnJlTnUgDQLryEADfsuPcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcDo0jL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06866606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 22:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06866606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcDo0jL8
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559930c761so14573466b.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 14:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796768744; cv=none;
        d=google.com; s=arc-20260327;
        b=YRO8CjREniLv9SNrfFJ7eqXRxMnfIkJfYCN2tzlgCdMnZgabKS2nGm8B5O9NdWNgh5
         e4KQ+mmUArlCbPJ/xDIGyQ681RYI39ca0vnKJW2soN8KUzprMjZKTq0STLPBRmb9sU6W
         4WtxHqWRK1aw0iTovTg20eUjly9xAY+3KIunVzZE4Jx+P9Gk1oVka2Rr8NqH7qm0UABT
         hkhAJEx9q8L1Pfm5SRhrESUJJjiw2HH52g9ge6TxFxQU76iNlyCLF7cLiK+wY9h/zewY
         Qvizit3b1mJavpr7tzCa2Rp//aaihceTGHlhh+PFHbTK5huY0SFT0RUHIyl/43u/TNZK
         0zwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=Xfl/CQ8Ziuh9waEQeiIa30FSVoSCD4PE6nxu1Kzsbvc=;
        fh=3MQyI9Vtl65ZMW+CHCmlJDblFp14DOXV6QWEmOkO7Go=;
        b=gqn8n1PdtLZYJu/V7RBA0XXb8tcwpbWzwA1dt1I0ZI4wGO767jUrO7M3DOghbvjmOF
         yw4mex/BOYD2cbozhaASTR6iGUAI/wzEHBQUSQs/FT8qGHh8P9+muyJw6bG9pNOINvfq
         dzbs5Mphzy3ZsRMT2pr5HX1HPJxOwNw9FHvsmGQMD0yss9F9YWgPTdS0WWvET5+LqvPV
         ZNQn6+WRr26yum1QZhN+GnD7eugH9w+elVjvC/QcbB4PZdlJrH2GNNrgCoYcSyrGjbns
         6miYMxYj11ksLxIw4MqXKhTffRWiFtnYVOkI2pj7Cghoam3JQpHYOReK+rFbHepgumGM
         a5Hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796768744; x=1797373544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xfl/CQ8Ziuh9waEQeiIa30FSVoSCD4PE6nxu1Kzsbvc=;
        b=UcDo0jL8kcLkmXt2YHQCpJ7TmdAh57k01IDId0N75dyVnGmHYdyXBl2/YsmREnO3xQ
         rDHmP+l9icror/GgqSVZ3IWX/EQQMeafKMjF9+fMSaY/z+DGjCPWZSw6P0f8t1+uYmVV
         sLJ+G2UXUzRPWKtVYr4gFAiV8yn1QcNziXuRooyb1L8AAlA7cCSisJftSne+3wbwA0JJ
         Rap1yvULMAhJHjph1uGdOkqhphGB8JobHuH+jjZxcv4uYlJzEp9GJfQ3sVvyp2KS+h2n
         wfbRXvSU8cqvCduLRwS0F0auhFWp8f4RzUXio0wOnDDv3Vyvu7OCGA1BIoIS4anq5M1O
         7/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768744; x=1797373544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xfl/CQ8Ziuh9waEQeiIa30FSVoSCD4PE6nxu1Kzsbvc=;
        b=WG9/+YLHAqyiZ1Pm+u4wRgmADBe18Brcs9fbFgZuPU6uj4eCptrsPYk42mP/CU3r6T
         i68yg5BamE7mJF5x2ufm5nQg9UGuzWsqfXiqtVtS3EN9joxgfguJzRGmZqCVXSewwCRL
         yW8hpxIy/YUhzY25M4iwptZVKDb2x4GUuZ60mBVVjxE7ijcGQWMSe0q2HKr0+wKPWAui
         2dq0XgVs4oiuuqghtS1YByFPiCpySHSgPSBYsAKGajoGNYDrtE9gWfqwW6vwY9p/Jk9d
         fxFYxZHsZT0fnDwsrunoWwbfvSyQvoCwd5Nuf7A9/ybu/lC3Imq5PIh9/d9OD70dEP3v
         Jq8g==
X-Gm-Message-State: AB4q+uFiaBHma8XfJHtPnSV2xsxd+xiCf5qBBOenipWKbIPsgE9+E/re
	3T9WLAdWl87K9e7yb16Jque/BKnlT21S+WZ6VnwaE883LNvp0nLm2llRFJPlXGwhH0hWpugjVez
	j4JjuwjruoH4a4pmeF18uk1Ho9xrZDtSq3e4nZn8=
X-Gm-Gg: AZFdTZccsaqU9lWxE9qr3Xx04aHNrTannRaL5dnCiAso0KkI4fIh3D/23vvVdyznuzg
	vFpLH9EPw1gJ9x+z5e6w3FJwemaF+fyV5fCJjTWvQz7tHMPwmbvwhRhLNw2hFHXKXFxmh3BMJdU
	2FReEZNlFxCFhonxHAbrp/3eRN5q0vNWDa/qVeDP83DVwdiatlJDQFZR/oAuKY7Puns6i7uVp9E
	iSJuWta1mUKYJE9iJHnwam4grFImLkmsPhNjozBbtagau99zFxDloBmiMHR4BvL+aOZYPhoipnV
	o2En+9rR90vlFTuWueYpTy/DqFP2qaEOD4XQwskgqyGNKIhNKdoILyUZsMlUX54AZ91SNZIQjp0
	scxvtCceRjBME8fhmFEAy++ICmomN3mhYZlgb
X-Received: by 2002:a17:907:3f8c:b0:c54:9fc0:dfdc with SMTP id
 a640c23a62f3a-c5596097465mr68340466b.16.1796768744295; Tue, 08 Dec 2026
 14:25:44 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 14:25:42 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
Date: Tue, 8 Dec 2026 14:25:42 -0800
X-Gm-Features: Aa3M54pu4tbblwHWwXmRfr-ayCdyoI-m4hWIA1VVHEYqbPJAotCcsxXfUPJXsOQ
Message-ID: <CA+7Hbh+=Fy0-a7P_NeVTQ+0Dh6vbW0u2o1jNE0ZTCQry4_Ox8A@mail.gmail.com>
Subject: [RFC] ASoC: Denali speaker protection and voltage/current feedback ordering
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Srinivas,

I have a working protected speaker setup on a Snapdragon Surface Pro
11 OLED (Denali, two WSA8845s). I=E2=80=99d like to bring the board-specifi=
c
pieces upstream alongside your AudioReach work, rather than submit the
entire downstream stack.

One finding that may be useful: on my downstream setup, explicitly
writing WSA TOP_CFG1=3D0x03 after enabling each VI pair changed the
first valid feedback samples before SP_VI from I,V,I,V to V,I,V,I,
without reordering channels in the DSP. The resulting build passed 20
cold-start protection cycles with no amplifier faults or XRUNs; one
isolated audio transient is noted in the test record.

I applied all 24 patches of your Dec 4 v5 at the posted base and built
the relevant ARM64 objects, including the WSA macro with that small
change. This was a build check only. The published Denali board
description and topology don=E2=80=99t yet activate the protected VI path, =
so
I haven=E2=80=99t verified the ordering with v5 on hardware.

Would a small Denali enablement series be useful here, with the WSA
macro change kept separate until the ordering is verified on your
stack?

Downstream change:
https://github.com/geocausa/SP11X1e-audio/blob/main/patches/0072-ASoC-lpass=
-wsa-macro-SP11-materialize-Windows-TOP-CFG1.patch

Test record:
https://github.com/geocausa/SP11X1e-audio/blob/main/docs/checkpoints/2026-0=
8-24-GOLDEN-V33-PROMOTED.md

Thanks,
George
