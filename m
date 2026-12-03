Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328702;
	b=eH+sltCOw9EKZf2KFNas9zmAPb+EhQPWAe3z72mXG9kW+CO33Dvi8IqMiPqQ23MxyQGQ
	 CWUZK2sihojRUMeKPndLSiZwC92G9bGtFz1sfuCkEMGUVvho5HByRE79rU6o6ZHHiOhRy
	 hZSAEJriFQvceofFic7WS/3LqaVaWFu/xZEsEPvf871Hr3zoMlO5cuKVjLTUrtdSwNjbg
	 /uRaeNiNh2VoLN8yinmSNmohJtyogDnQxasXGiudI7EEhx6jimvHRLuPYnVBxyAp9rNF0
	 crgXHKPVdUvPl5b/Y6+vThMoQINQSElj9pOW5jYNbWJyiXy9ibFQAK+xcoFG8G8T71g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328702;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BHo6hunemUiO2bNNJLMYI2dzFD/S6rk5bUMHbPRU0NQ=;
	b=rK5adfYhC9p2T/K/aQzcjR0EJCrjv4Qp1LmMyStFQezCnaeij96xDPrmoN+tYIdCNs/d
	 Zg8Mw4dVtswJCJk+shqtJBwXHp/00CvPVLXtE0FwHKV+VZwQNrrwezl8AcclBPKNm5jTx
	 2lOZzhx8mkFxfPepv+UmR0iuLLMt+tyyPIttnE8orlJBtXrzFdY70pJf3CC1m9TKOWxwR
	 VePrYH0Mh3C+JVrnxeSti+Fm+egPGPzHnYlTsaHGIkFg58J1eDA1X+RokMBYNok8qGnQq
	 BkMBdE0HpEc/yUDHm91K0bZOAIubwYMAns4UtMVBOUaYAJzuKAK+DzV5uDJlAwZYkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vuwApC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69641606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 20:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vuwApC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BA651F000CE;
	Thu,  3 Dec 2026 20:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328701;
	bh=BHo6hunemUiO2bNNJLMYI2dzFD/S6rk5bUMHbPRU0NQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=B8vuwApCZzHk6mdtJrT2lIPkXOBXHuAz+IUfGqbNsJvXqCmdtLSR+cu2xdSTtLGhO
	 yDcgvbD7YWwQRYesq4cORcGypcoJBRjDEpMUmv5p5LzR4kCKz2XI6yoJ6f0oClVqi2
	 XxAJ1bJDtsPGqtN3OVGrDzVCNrtDGZ/Z3Qz5ZTuawlbitY2yPasNTCvQpOMko9sKVc
	 qTwxbrMNaVOcy8zVjq8ZQY203CD5S12Li8k31VwMws3AUYFf/BhFiH1AGgFI2k0LQ9
	 oWCOv92uSCDMuIU7aqn7YbfFFzwPPfapULRcXu65ZmYxIJon32jNQAsFR0m4BO57ha
	 rXLTfBumwhUnQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ryan Lee <ryans.lee@analog.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261129-s2p-v06-v1-1-883ca2ec3c43@mbzuai.ac.ae>
References: <20261129-s2p-v06-v1-1-883ca2ec3c43@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: max98363: disable runtime PM on remove
Message-Id: <179631850983.72655.17888666670518142626.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:21:49 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1110; i=broonie@kernel.org;
 h=from:subject:message-id; bh=k6t3u/2ZsfgpgiiXZHrILm33TlAFBo5OdmB/QMOsYSQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFz/wq4rmcMOXJ/ZBjRS/v2f63DWe5s1tCy1Xqf0fsH
 /cjGYuud5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAih24z/PeVqI2Jd+LpeGsw
 71f/zb6DjyQtQzaaXI6POTJzh/wiv/cM/wtPGOhOuuam8lyp6pc9Q3R+dLLvSoWtl7PFXl4Wbvj
 xjwEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 11:29:15 +0400, Arina Kharlamova wrote:
> ASoC: max98363: disable runtime PM on remove

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: max98363: disable runtime PM on remove
      https://git.kernel.org/broonie/sound/c/446d6c0ecb25

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

