Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620869;
	b=JfhePW2sJ5ZBjhB1oEY/x22/2HZez+W5jCrAID37YHj9zZiFBrn5VOCtniu8/T1GVNGB
	 hKfeHNhso1o280wrP9L0PTUHk6Z94DpdsV8O2jU1h7/pHRseCjiTROg2y94v+vVvZKSpC
	 AzsQFHR8TiaM9bjKGnlfGg2eIO8tn3SgWYDcRbQtLEWh3DGUadZq3p/Jcf4B+fjsXE0S9
	 b47mxU2DApMeF4EVQZLUB6HRQKzqbDgKyzAnL7r+brZ+KYINMwbkwsGn6y1j0FXyPUWAM
	 HKNkv/Q+qAjGOr2NUaHpsGwa9kb/+N2SaG/g9yxbNhCMGn+ZLE5q2Uy9GzlcoVPT5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620869;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lMyO6O1TZ136gOVM0gX21gt1JQ+JMoglb/nDT1EE498=;
	b=dwTIdUxJkEebWu0YHECTc/ghFHKwYppzQLF3v2+a8TxjaeLdKWZaE4KMMQ0Dt8M5cipP
	 4+o3lNdWDnXzC3bOlDUr2tdnKjAhz5hmtcjRvUpd8ViltFVyYXTq5hGAgEasWjVRBmQ75
	 ysE+RD5alqeKghsIJuFolPghYCO0Ny3nBUbw9HYiF4pv9M1Rw8wrhNobCuO/dE/fq7laa
	 yeuSJy3VeAqbCYrEibzTHamFqzvgngMzd/S78GPyzOO6pbcx5pRBWwOZPP3u37IRbAhVE
	 6zPTdrS4hbPlSB1Ni2LxWxrdKORiNGdIxw4MwF2cf3UZJ5Gel5vd6gdr7TpRT8OolLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=u9pQCWN5;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB313606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 08:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB313606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=u9pQCWN5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798620866; x=1798880066;
	bh=lMyO6O1TZ136gOVM0gX21gt1JQ+JMoglb/nDT1EE498=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=u9pQCWN5b9PFFPiUmYrn4LXH+YRM4bFD8yRkpJbElfOJWCnKFy3NqqmZVjH3z9fBE
	 ahlpkIP6zce3T+laAIUNB/MnB9qNM7g7YgD1jrNi+nnvNAQoghEw+wquZyNRmFIEvC
	 GuMX4W/uUgh7uf4oago12tgjBSbFf6KUqamuEAW5GDxbdoQ0OWJq99OIELcDFiG0w6
	 niXjzAUWFj6K1Js2l0rQWLychMWNt7aTYNgQiDGEcjD9EH7KF3s9WTdJJxyqqoGblD
	 DH/bAINUi24E2mvgCuZPiSALBnS5hf3f0fDSNML5HTeSke/ciLNAPS/v69/jOfxf18
	 sxuvVx+P7FuOg==
Date: Wed, 30 Dec 2026 08:54:23 +0000
To: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
From: edengilbertus@proton.me
Subject: [ASoC] Volunteering to help maintain the Axentia TSE-850 driver
Message-ID: <Dme1CCaRt942Dt-7HsPVJBBJClbF-8TjH7cnrLLQPpAOzAVCTiquM5AqqmSRqn7TCqMoi6mvGjDMved4fOp9dsa-LwYgK-7eBRfJbYtWMkY=@proton.me>
Feedback-ID: 119289219:user:proton
X-Pm-Message-ID: 96ebb00b2acdb33c8827a948103e05b700e9e203
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi everyone,

I'd like to volunteer as a maintainer for the Axentia TSE-850 audio
driver, listed as orphaned under AXENTIA ASOC DRIVERS in MAINTAINERS.

I teach embedded C/C++ and produce music. I haven't tested the driver
on TSE-850 hardware.

GitHub: https://github.com/edengilbertus

Best,
Eden Gilbert Kisekka
