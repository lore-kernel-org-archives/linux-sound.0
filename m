Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220877;
	b=G0uqTk8CjsgqUYeoijtTD+GTVgvvf9znjEcXhilrGY0CJfhR8vdWrPQG0O/xigFeOiRo
	 YjRQjB9Nvx0qrtRDJqPxRd1o+MxRRV+n4F6PrAZVY8y8VIxHgujfPV4in7q+6Hmzph5JL
	 /xeIPc4HdRw+UK3KYkeIBBL6MCeKlgksZZDhLyVWHvCP6NsSxLlt4qyx4krIhVAXcTrGD
	 HdIRFxF/R/VZSa0IHT9Oeb/9lkbBG6rFrDoYDvyK5C4Vm4bWuYKUgBt/PKgC0ruluCRLt
	 LH99zgAxNin/04VLPTec8Xs44kLE/YvDm85eMbZJyN1KK0AV9T+3plD8zwn8MTQWlHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220877;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=vizoqWko+D7qhzu+nmn3tyEqhuLeZqT5CFZvzoGlqaU=;
	b=OZNyQ9SbTd7I8pFOh+bx9HSXlo5/vQMrRWVgAeIGfudla/jIbp0Jo93Cgzy0734G8/t1
	 qmXY3feTRhlqpiG0Dax/FxpfxVsUb0sl1zQrNRyVSd5vl0tCJLMSmX3iGDZv8dZ8oZ3P5
	 OfpenDehwpaELDgHZbZ6F5ohRHsVP9yMxn8uctD58BxyZO9GFfwQBbyyJg/t/Lj/UD2gk
	 99Q2x06tpsbGMuB4WA2R9M2MNFa25Natz+M8z3teC/zgmMjId8Jnr1+ZkmnfqYezVpy+4
	 zYjdefsbKxX/y9YI4IPelHonRA0trvSkiLgJSzNmevYaLAZot7f5IMX4XTioKCir2wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReFYWoEC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1743C606A322;
	Wed,  2 Dec 2026 14:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ReFYWoEC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7AB01F00897;
	Wed,  2 Dec 2026 14:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220876;
	bh=vizoqWko+D7qhzu+nmn3tyEqhuLeZqT5CFZvzoGlqaU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ReFYWoECmuL+R0n91rBXcICAhvsl4qo9RU074p8JL2ol6Thw+9flWu56pboN+MFzA
	 azHss6IwkrADHNqpaNCpv2H4yWnceGnyLYmTGQl8ScY1b0Lyo5t2Gr5Sw7xa6vr3bB
	 fzARbdhET0GtZVL2G41jKimLVpOK5bDlti5IKwhVZagS7RI+wOPMGcwijmYFSBiVJI
	 h0Axkxxjy/w0+A/3/EPDAowV9aZLT7WeEqjXfmeYLTZ00bUPqC9ZRrPnREkiWDPAkM
	 6pqdm8U4ChmQMS+hUiQvXnskssm6chW5MY0oylRjpkP1Dgq0zz066Up9UIGHoJeTho
	 eunDLWTT9o1Dg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: linux-sound@vger.kernel.org, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
In-Reply-To: <20261125111850.1380699-1-ckeepax@opensource.cirrus.com>
References: <20261125111850.1380699-1-ckeepax@opensource.cirrus.com>
Subject: Re: (subset) [PATCH] mfd: cs42l43: Add new register and bits
 needed for dual jack support
Message-Id: <179622087387.65311.2229405959206919719.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:14:33 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Wed, 25 Nov 2026 11:18:50 +0000, Charles Keepax wrote:
> To support desktop systems sometimes the jack detection is split across
> two separate jacks. To support this internally in the device some new
> control bits are required. Add support for those bits to the MFD driver.

Applied, thanks!

[1/1] mfd: cs42l43: Add new register and bits needed for dual jack support
      https://git.kernel.org/lee/mfd/c/8ed14e2f8bcf

--
Lee Jones [李琼斯]

