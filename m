Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450104;
	b=fEIminsLnJV5urPkDGjr57gDLCmXRY6nhSKWRm+/e1Qb5A/Di8iM8hREq4seCx2Se1jb
	 e3rUqTkBB+4v+0NZotlAfFmCAmU54Vqv+/g88DwVZDCFZCInWsqo0IcuAIQTJPLV0EwlY
	 Me6GA5l4DYCMnYrCmSH392vr/zp9xcDhWCAyykTqmj3AKXAl7cCvSkZFKMM5xKKIURMec
	 Ws32BRJDf5VJCCGqaLqu9SAWRXrtS9rL3MECFOPElei1ap4XL+i0RknK/Kf/Y5aA8yCoi
	 4CwBCHiWGvNGefroojU0wUhbTIjQfqaNeJzLBWQQFodjJiLgPoGQXivSxTiaQVcWyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oUEnHZJM6QB1mKVzhcncgnVbT8d/Nyl6tWtiuvYplSA=;
	b=QLTKawABjBD3thUTiUhoY+KBUYXfKl0x7uWqRsr/rJSV7hwDOsbN3F1eWBUrHMLuV3bR
	 AzkeQBfRDPNPDOwjB48oogAsK7vfC7UdQf/e3l8U/V9jebcbICv6OQk+dB6QmvS8mJwyu
	 9TsrXG9xdxhqTwuQdtiMoitR26/nqWU4OWqrw0p4wThv4Y4+3aCdfvifimdYT4NohDC0e
	 FwCrgzt1E8KTGPtDtwEmNHetoAKg8beD6LszzRzJyzwMm30SU0P0x20ynBEdHOu5cKbNw
	 BiVMDk63bvIlakWXe9i29Z4MC5TIlVs3fb1usOP5mN/BsIs1ZxoZe1S6y0wfMxDUZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tEJkRUG;
	arc=none smtp.remote-ip=74.125.225.74
Received: from mail-wr2-f10.google.com (mail-wr2-f10.google.com [74.125.225.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D715606A31F
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 09:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D715606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tEJkRUG
Received: by mail-wr2-f10.google.com with SMTP id ffacd0b85a97d-4f13d8d6e9bso1789976f8f.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 01:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450102; x=1799054902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oUEnHZJM6QB1mKVzhcncgnVbT8d/Nyl6tWtiuvYplSA=;
        b=0tEJkRUGYilqQH786A+5rlnN7HhfHTAaoFmEXzswmrXi3U0UIP/+cn5lcskbiB5xJC
         lnFXMpoMYIrXjyb53J2EkKuiKiy72CVm5EzfZaFOtpcHkqUCBm7zlraINStcMBJ4Hf2B
         5YuP/IxtVYhWMH+Fr6pTUvG/ZYHCKd5EzHJ7MnzLA9ArPIC4q7eT9yReHg6vwZ6kHerA
         btBkBIn3U5NEAV2fWpwH/prXVJYI2sRA56na4iwiOfaVo+sEQGABereaf3B0XtkNThpd
         qhfXYJmAEhT/8NfRs/+2UGhw1zGJ0haM1yyHmNmWXd31EDWtQCQSMjLDFZ18vNEepUi9
         Fu8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450102; x=1799054902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oUEnHZJM6QB1mKVzhcncgnVbT8d/Nyl6tWtiuvYplSA=;
        b=dHkFMRdvfvOj7Ycf6a1jSlTXnBzpoG0oiHwxOZoCgcpDevmdVnJVoYtVIosK8Ff4XO
         LJ0AFHKOFLXg4AYNHfnaV46td9UrD1u19+mQ6id5l0cuu61LBpPGr1Nqp4I0rWUJuqpE
         cVuXNWGFmqd5S+Tn+eI8cpxqonR/9dgZ+CbJQZuzQtK/Ii7lBPOQEYeAP/bRssATMTSC
         +krSa2MXmF4zfDhdk9UiCVNx+4vrHRIEzDBM1h1Mn6FXiGQH49urKaJPlBCQIAJfhgkz
         Is0LSqvYk8Z72yauFEAgvEUTrG1xkTKftxlr3MKw8r71L4uBb2NvKNZ3hVvSvr5hWt0G
         H36w==
X-Forwarded-Encrypted: i=1; AL+hErE0AaafXBNuHh2CylDfxQbLC6YsT7NgcOk6wq0ibQ8eRZqI/QG1N2b2f5Ss4BASgjPYFy3WeIfnfWTpgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEc/xCKHaohZXpioNJzQkzMj/CIg+u/2yI9vMkOh9nub/9fNu2o
	BtskDrvd0faZtzivkiCLyTVuRcZPJUedpAqkrc2WJ8fW/LDYU2wbUTDi
X-Gm-Gg: AZFdTZc0Y5da9JD/MEX4XN5CMJ3i/Syt58VBNQruG6rtgUbgIBNGQ9ntz6ux2P90Q0t
	wKUPa4IjPiWDC9Ws9lhNZvlVHhl44VNoovHlLF6MggBeNYrg///iYfxAttnDo971AI69YOp3oHN
	cQdRnf16RND66Fmov0J7xNCPGeIlyy4pb0Ec1I3M3DjEooQk6Bte3FaUlocZNyqGLO18hFLcD4U
	7Au9vD8swQJBdXwOulQRcLzAlgOpPDmJusg+iU66LYmaLa8JxbVIzNrDsuNUKLD8iLOzJTVTsX7
	CiZgeaZJ4rGOd9qJ0hc3RUUg8bXxGqWGSfwkLfx/PCPF49F2+Cu3Ly8APzamVVKakEuyxaiU6EI
	4h8/btjftCf5mm4XVlzhv1PxsaEqqWkmLHzPqDj9LGNGxthF4Ie1I3O0gq4i08EnkakCh4Q7V1G
	cgbkmNoglVaED5i2/GC3OhApAPMDDpqnExxwZwlwnM1AP8AcJNxvQjPIu0u3uvoQ2QntTS17/OR
	pjuysx/T5kAwx6IHrZ0Zk2YWkOpCbEoeIVBkVyMOjtnVeKxVxM37OQUA0cYhcGXMcGWmoldu+it
	mmJe3spYadz584V0kiDTRjMaz0WctuKoP6QcbXcDVtHqY2knPimdQmayqVbbQfFpALFSFWyY6ui
	9gBAzYpFgsHldT9NCcHVnRMIQY26rO52pMw==
X-Received: by 2002:a05:6000:1843:b0:4aa:812f:4cc6 with SMTP id ffacd0b85a97d-4f00dbffbb0mr31047937f8f.22.1798450102284;
        Mon, 28 Dec 2026 01:28:22 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm26627255f8f.5.2026.12.28.01.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:28:21 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: zhangyi@everest-semi.com,
	broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Mon, 28 Dec 2026 11:28:20 +0200
Message-ID: <20261228092820.3731118-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <03d601dd9678$8f217780$ad646680$@everest-semi.com>
References: <03d601dd9678$8f217780$ad646680$@everest-semi.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 28 Dec 2026, zhangyi wrote:
> Regarding the I2C address responses of 0x10 and 0x12, this has nothing to do
> with ES8389_PULL_DOWN,
> and we do not recommend modifying it in this way;
> the cause of the address error is that ES8389_RESET is set to 0x7E in
> es8389_init.

Hi,

OK, I'll drop patch 1 if your fix works here.

It's odd though. Replaying the writes from es8389_remove() one by one
with i2cset, the codec stays at 0x10 until the last one, 0xF2=0x00. Then
it's at 0x12. Writing 0xF2=0x7F at 0x12 brings it back. There's no 0x7E
write to ES8389_RESET in between.

Only writing 0xF2=0x00 while the codec is running doesn't move it.

Is ASDOUT also the address pin? That would explain it, if 0xF2 turns off
the pull on it.

> I can provide you with the test code, and then I'll provide a patch to fix
> this issue.

Yes please, I can test it on my board.

Mark, please don't take v2 yet. Patches 2 and 3 don't apply without
patch 1, so I'll send a v3 once this is sorted out.

Alexander
