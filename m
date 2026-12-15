Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416830;
	b=rQzBbNdXt5mLsXDx+YE0uylZAd2mDLZSug3hW0hZRIUoR7Q7RqIecWrq17AekgGfygbg
	 b+aU8/JIi1xmIGU8VauBgnlLf4q2zrgCUDDJAHQMx9z75GjVCbXZTncHh9vneROG3kKmE
	 xlcB/mz//wTvGDZSlQ9MTLpbT+krOKb+SNCLIg3e+vpZP9Ayu8e1SLntVnf1Z6FDTBce3
	 J5meykexNU3hA7IRYhypqL1aaFNjt73ExTn3Cjky9jRhTtuePfY89mb6OwhwKwvTGq4Yl
	 BtJcVn2jf6VOgwJGNjBPrPy35OxJHt7JqIN9qXXtYPp40mB/4rBtwNTHJCpEedTRBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416830;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VALhEI+V+eJsSH3BuYKBghMd0AKV6l8cBIAHAZ8K3MU=;
	b=g7LAZ3n0ECaCN1yPVaKmJddqF+yDwRg/6S5hH9xOLSX5Ep2K/FmceQtGOLVPEdcQO2Oa
	 NVudYBCHwi2K4Bil7+DE8ol17g/yotNmgyAjhBf2xSstP1UjgV3q2aHfL21QWFIofEK0p
	 +JB7Fzei+vJ7prQS9PzKDxzAVvb2hGZfv3VrbnG/6TeD1UhLxIzdFy0UH7znR1TIkFqKm
	 JzgmFihxsPVj3fcow3x443EBLDRowkRXYsBbL6oNQAg/QquzZb7nUNv7oU19xO4SN0sj0
	 6+JFevyw0v2nLFqWbtQ03QS+FN3ByVU0/5nHT2TAUwAbJonynZ0LDt8fKXDrHb0nTRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMsqZOGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A782606A326
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 10:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMsqZOGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B08DD1F00936;
	Wed, 16 Dec 2026 10:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416830;
	bh=VALhEI+V+eJsSH3BuYKBghMd0AKV6l8cBIAHAZ8K3MU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LMsqZOGRwah9DpvgYHxgetIlfu/VnQdbURYwECVwkQN51/tj1gKb6WSlpq7mbGTU6
	 HlIwuV9mbY9rKFBs9e11IpVz4Oom9L8SzgDoQg6Z3kgdfySEp/aH6cpzjhUVKbMQWZ
	 dGpXBIRtWiWMoh7ZwfzFkPbHcHYcD9+k40eN8W8pCICQikfJRhrrn1ooFn7oJixVpL
	 khqGBC7BY6GnFovR3Ya8by3htWaubefk308HGkJqWsKu6Zn697aYZhtUYhcnBp7UnL
	 /hXubrY8jViT2f3Vdgf016LqxFrePJd0rcv/+7BpSuVCEmRDeDkyu0JkZ6SuOyg34B
	 eWeFjY7a26MLA==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: tiwai@suse.de, 13916275206@139.com, perex@perex.cz, lgirdwood@gmail.com, 
 linux-sound@vger.kernel.org, baojun.xu@ti.com, k-lu@ti.com
In-Reply-To: <20261215151524.954-1-shenghao-ding@ti.com>
References: <20261215151524.954-1-shenghao-ding@ti.com>
Subject: Re: [PATCH v1] ASoC: tas2781: Remove redundant ppc3_mapping_table
Message-Id: <179735365749.5619.171966108290009682.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:54:17 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1119; i=broonie@kernel.org;
 h=from:subject:message-id; bh=7ZKCtW+U1DP7KSbzEVnVhYEnlgYw6H0Du2zq7r6g1j4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0qsvzUk/OKtX9tyZhG8uxzf6vGp/6z5D0CrshtbZw
 DjJGMZZHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhImCPDP9vn2zZO3XFQQWNq
 vKPC9+M1tyN2nz27Uzuj1UOoo5UrTJaR4Qe7lu/trIrk1JWvr8VNfhCVGdtzskzNm09p/Wpm+7Q
 VDAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 23:15:23 +0800, Shenghao Ding wrote:
> ASoC: tas2781: Remove redundant ppc3_mapping_table

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tas2781: Remove redundant ppc3_mapping_table
      https://git.kernel.org/broonie/sound/c/d921301ff7c3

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

