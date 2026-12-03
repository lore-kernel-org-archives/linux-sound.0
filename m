Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315683;
	b=kQlQ1uWeiuaLgyZVPRxsVsfNjQJLjpWOqKx9MWoqEWgyVMDMAX5Lqi2LoERUFD3smJx6
	 DoUsYsuy4pa6v1wc1o9TrvbnMMl7gMj+hNJyO1IrX5VgeC5rJRA88dCsiMYo1jdY7ts3P
	 BaUcyr2379tpfWIaFoGNtD+t/MWfEz7NMMn6GiuS4VVF1YBR61tq+pPuiutQneCp9r7qS
	 YVtsfPOarurltir2QLC5PdBCesz6TbQX6aJhysc7rGdwd/fVBFa7VAEWkSAQhp6Cj1ud5
	 fq3VyrC8LciEv6L3zE9VBWezCB7unwnoiPNI4QvtNDsFv/Xl/8loyG6dSIq8Qw0VBYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315683;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1HwyMNSrSKE0dbcvjQLk1PwSS8dmzV1WSyJ5Ouax9F8=;
	b=RAUQ7qTRwU8CO7Pt3GP/GDo4UdYHMCZuLrh/mp3snQkwScex2cZvb00avNdxfPAbWu19
	 L6et9MVpIhsGPtvyfOq3M35/j5evIGY1mtRbENSrKIAxMPM3BO2U40C1tJEs0AEknwr3b
	 gMho+eYMz4fp0groPtYkp2r99yL2Ek8GG5ijPbmvM0AJJ4WcM+Qf5dF3lzDvRBeaAkSgf
	 RJwFC3v9UOquwbN2DsifJohMi9VbqxqSWX7w8JEfk5NpvFxxz/MkHcc/uE0iX49EVPGE/
	 mLF6QWuDaOBnluwCKeat3aeQ8jHCLt2E/1qrlub/mSshABa3WgFe2LUJsT5d+djUoUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0Rqq3Zd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39C2606A32C;
	Thu,  3 Dec 2026 16:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0Rqq3Zd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446F81F000C1;
	Thu,  3 Dec 2026 16:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315683;
	bh=1HwyMNSrSKE0dbcvjQLk1PwSS8dmzV1WSyJ5Ouax9F8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=I0Rqq3ZdGOPtXKARWCPVwS9OPvatI+CkfaETpf/79dqTW/2LXEw376ICzSrARWRxh
	 ztpXbULri2e+8TDBnD7x9llkR8lJ8bFzjKnw2uvl38UyP8GeDRUnAmCiyn+LBCf8Vo
	 +5MR4pso1QDDyGeHOhiY+KklECgZX1yDrTCkv7yGTplRQCpd/6k5pHyaSbe+ICHGzl
	 Zk2sXyjATcbX+K6f5tjEgrpcMn7yXyXmlqkbXfhGliVlbgZopLmxZArpYCktz1LAKR
	 UazgCTGShu8xwcuAP1FK6/kmTFMo9Ao5Su4tyQYZ+Gy+Qct2CnvGbXF/SY3noGY6nM
	 Sbb/rOUUQ40IA==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ASoC: es8316: fix MCLK_DIV clearing and 20dB mic boost
 routing
From: Mark Brown <broonie@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Daniel Drake <drake@endlessm.com>, 
 Katsuhiro Suzuki <katsuhiro@katsuster.net>, 
 Matteo Martelli <matteomartelli3@gmail.com>, 
 Binbin Zhou <zhoubinbin@loongson.cn>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261128034210.746029-1-idleassetsd@gmail.com>
References: <20261128034210.746029-1-idleassetsd@gmail.com>
Date: Thu, 03 Dec 2026 16:34:38 +0000
Message-Id: <179631567854.72655.8284459888803499467.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=341; i=broonie@kernel.org;
 h=from:subject:message-id; bh=DbbR7ayhce2Qb9ib7Rc24GeqgJmvzBEczXddFjCy3Hc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFZ8knyyt0bEtmFHlk9KNT7KGAQnEl59yZMo8TW3+rf
 mOaM1+ko5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABM5co3hn/b/rlubdLhC2f35
 VoW9vy38t+nwQzZ+wbNWHkIyZUssyhkZpokFqr4N6midX77q6Uc1j2ztJMui5kvHM9OUty2JUa9
 nAwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Clear ES8316_CLKMGR_CLKSW_MCLK_DIV when switching from a halved MCLK
> back to an unhalved MCLK rate, and wire the missing 20 dB microphone
> boost Differential Mux DAPM routes for MIC1 and MIC2.

As covered in submitting-patches.rst this should have been two separate
patches, one per issue.

-- 
Mark Brown <broonie@kernel.org>
