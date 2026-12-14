Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332389;
	b=G/IAqSxUkZhg+IEI2ksYkQtlBG/dRYXOJW64gnLl0kjRnjR7TkVqnwMgVNeLiN/KDjUA
	 RiPEmwgIiRkOICBHGtlVauuWpnxKG2rD4+VFE+agDiGte+kigetD3U9GanEB1yh+fr7cx
	 fev/670YqLgaZfY7siiYyIOVPO+6ba92Lfsp1zwdvwsxZOAtHkWj51EEf4yZobhBmBhFs
	 IElCK33BaBl0koZDZfoHhKEvS88zwxde0sLU4zzgLE0w6TIa8Gur5mTpeOYw0SVtbGdgn
	 VbhMnFQg0sa5ASMt508cr0K/564KcmiyXFc8uCbUPge6/aTqTu5gwnhcBEEzbB1zSyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332389;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iN3S5Jbzv5AZt3R7Zf6aABIq6SpHGpCp9qK7T3uiZyw=;
	b=iyWSbATHJSkQiw70hIuMebiTgWh63Yimn1jzWXkkjWc3+TLS/HIfnXsgpSOe5QKrANft
	 KoxhZyYfy9AB9dUKYzyYRudZLD+sTaSrUSlcZBapk3CDt0qrslYESJzMWlNbIMlIUUXGT
	 LIgGw4VEzo+Lo7Aeun2OONIvWlIi76T5+dkOcx07IqNMmtgp6h1ofcavSQbvvL8pzRCBB
	 ygb+Awl8Hw9DY5pxmDmxEqPA89yHipl6oJI9zMx5b106W61NWG4RRoLqsY56pYlHkKhqk
	 KDA3Hqomchr0QmxMa79eGGvWFHSr9njJsG3+9OZzYgNz4X1h3Bl7y/W4PrneI25s+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IegBp0q+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A47606A31D;
	Tue, 15 Dec 2026 10:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IegBp0q+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A411F00936;
	Tue, 15 Dec 2026 10:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332389;
	bh=iN3S5Jbzv5AZt3R7Zf6aABIq6SpHGpCp9qK7T3uiZyw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IegBp0q+upXqvr90BQkVCv88TKMi/W4LL7JQ1+HEFdG+AVy9iJNCLrF8kt5Fibn0h
	 ldt0S2LIQNcCP8lCgOHJOUhpSOm/U97IF/ecCCDtf3Cmx37PitxVltCygJj6p7iInJ
	 HcNh7ytCOOv7XPY5RxpFH5/Nnv4SJ+ACy55mYBm3OpuXBdHCuj1DSzqxIXRdkz9t2/
	 LoRCOLZsVejyWoXLDr0ugR43Qz37pSWe2sZc6AE/wWUt7wGWO4NMkZsyiBz1syMYNe
	 3XzgqpuFk80Xq5u7gQV+jtguW4syBcDWjNQsgkWZ/9ixiA2O+z1MMNJvqKURlh+9iT
	 kskr8uEsArw2g==
From: Mark Brown <broonie@kernel.org>
To: ansuelsmth@gmail.com, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, liruijian <li.richking@gmail.com>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 phucduc.bui@gmail.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261209083801.73985-1-li.richking@gmail.com>
References: <20261209083801.73985-1-li.richking@gmail.com>
Subject: Re: [PATCH] ASoC: airoha: fix DAI node reference leak on
 an7581-wm8960 probe
Message-Id: <179727047926.34690.1870191551455328978.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:47:59 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Pj/uX27WUPFnThShp0Px+TYhzk2dXSkvMRHtd2MRiA0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVZRfItLZ3Vq+zm/th4QtLzUvuhnWF13nq0sLmnFYrZ
 NTXXf6po5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABM5fIzhn7LodZ0oH3OB4ycU
 mk8U1J5l5ueRv/uqtuj5WdXONzv8zzEyvJp021+ok/nN6R+9ZdsdPh2JVL7VIb6+baE3m0bTWjs
 WdgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 16:38:01 +0800, liruijian wrote:
> ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe
      https://git.kernel.org/broonie/sound/c/f54fe38fbfe9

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

