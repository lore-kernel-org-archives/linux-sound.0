Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812091;
	b=GN00K7DHtIm3BH79++EpOISeIybAuDOzCct02ev6gex8OafUHc2/G0M0hJVFWLwY1Z8r
	 +aEs0IFuTIcOsS9eRFpg4GK59DSATblhDD9QS299Sg3OjttQryVgGVLzsuXFB055g5fPg
	 Kw2LR0x6WaOnNRczYL82Al1tNGfzoA12oTauVbyKdzaqm17lEvleJl6RDlfpTUeMGnvFJ
	 RAAoQAriH5zoOblVtWOaRmElvbDkiCnzhjtObRBriyA1SYJk0hSfbc5eeJ2r9wGjU4ldY
	 4rsfbNRgUYSdHZCzVX8gPeqJK/LvOXLqgLJwU1+mz19iCPnYMAf6tLRUoDvWPH429hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XDZVWkLBJKNXKcUVGBlqsn2Mc6GCMFNaB0YFGMXVDqw=;
	b=iBtxWWEJHvIx7i9f6WPu2O5dz7kKJ3V27sHsNp3V8fvO3n1P1PmaubDJeiT12bdal1Do
	 IbeFelanln2/L/zBVVbW+j7rK8DgJG0XxEFqvPnjy6S5J/9YxEpW/kEfYiwQXxb3ieT84
	 5fs1PHj/IAVTULTtH9xJD9r7bfyLAN1R8mZVDeXfzH9IKrZtbknBVrQz9cjbm0ebGZii/
	 V3Bd0VHk7BPy0iD3vperrq0SuL3b/+4PIVQXpJOjLDVzAOL9JIXkNTd/bsPICQ0Hev7zn
	 P+drVZpJ1BhpcIX+CtktmlQVS4d7D7MvE+cmccwsG9DG6UauolBI9XiU4HdnIhLmBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcpD7LDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9567606A31F;
	Fri,  1 Jan 2027 14:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcpD7LDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF941F000C4;
	Fri,  1 Jan 2027 14:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798812091;
	bh=XDZVWkLBJKNXKcUVGBlqsn2Mc6GCMFNaB0YFGMXVDqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcpD7LDEtKhHhCL8xPPtkYjLvfi3RG+/cz8Zw97NTGOw5DY1vQELMWYN37/2oCBTt
	 xzONuhSl5bPlvXLB6M+E3ejZ3z9i1w3Xg5Tg4AciFG6ulTCKo4o9VF67N74UWrUd4Q
	 u88zvlH03wSBZOYso6GrzLoFpSsmkQf2HDQJ/+8I0GhZULssAGyTwXfmMN6Px1WRd3
	 09c/r2nTe2S0nSUNxnFPHAckyjsh0e4pvRCLWOwra8sIntMhNaxTGHV+PpmM/brT+P
	 iBbG7PExK0Nj65pKg3jTykQq8IvM3M07C5V/KiOXT0a+0gC6UcmnS1CMc0c/04f5pj
	 r7pcMTaTPfkeQ==
Message-ID: <sashiko-outbox-294748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] ASoC: max98927: add the DRE switch on the MAX98927
 only
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miguel Sobral Teixeira" <mest2011mest@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270101134048.59477-5-mest2011mest@gmail.com>
References: <20270101134048.59477-1-mest2011mest@gmail.com>
 <20270101134048.59477-5-mest2011mest@gmail.com>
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
Date: Fri, 01 Jan 2027 14:01:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: max98927: commit message misstates DRE Switch registration
  order
--

commit 0faccb1a10dcf890ec7d91d2569e9c0bb29f9184
Author: Miguel Sobral Teixeira <mest2011mest@gmail.com>

ASoC: max98927: add the DRE switch on the MAX98927 only

This commit moves the DRE Switch control out of max98927_snd_controls and
registers it in max98927_probe() only for MAX98927 devices.

> On a MAX98927 the switch is now added after the other controls.

[Severity: Low]
Isn't the DRE Switch actually added before the other controls?

In snd_soc_component_probe(), component->driver->probe() runs before
snd_soc_component_add_controls() registers component->driver->controls.
Since max98927_probe() adds max98927_dre_controls while the remaining
controls stay in soc_component_dev_max98927.controls, the switch is
registered first on a MAX98927.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101134048.5947=
7-1-mest2011mest@gmail.com?part=3D4
