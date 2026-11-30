Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127974;
	b=JBDTL1yOYaGubByYNMHGgfky1rG7GOMtcyBVGy5Vh63nPD9/uR1d3sTUkiKXgszj/Foy
	 leolMoyzbT85OdD9jnoIMD7FESJHG+XOGz5vQuc1953eH7I9uhJQAXs4Q0HyXsdTui4r7
	 UKowUIT0qhz6cKEGcTMHKP80Jgfcz/xUk2P/Qlok3Xnb1my6ODmxvCY5Z1nStPKZipRQw
	 oyfsKd2b9u2le9+tMcV570rj+gw5CVPV89B548+nzhOZ+uDt3ykcnlWIxYUh6+xXaz+4p
	 EtV0dfYkC/yivIiVGK6i7Werwt+/dx4juRx+Gmy6cf1UrY6sTuTsSyS65zpkiqRDZ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127974;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a1sagziai3QUXAWASd2Bu56/JNazllfqFjVKWza3Wis=;
	b=3JWGhj/4QkJTfqo2ocEpT2WumntnLQVs2rq9iKOjcmxrEl41SbivCTwO0/CrxCsGkp9P
	 JJ+qjtSwH3M/fZbRUsmv0OH0ja5O3WCqYMBy3VZYywtMAQA94iYw+aC4T65KSSvYc9pvr
	 QaWOmwUwcxK0i9wgTC5gxJ9xMA+iEmBOwtHnlnbFKfbcNe6DlnIMpZUNfUj6r4p9Copc3
	 OLm5anLxoUVvyKWlvujfXl3QMdCTFDWiuYP3Ax4ZRnT2LfK09AQdwhPKKFqWpqv9PRkld
	 uVMbklbj8y1P29Wn4f2VImisK7U5eTu8TpFKfxe8Q9WrPMv0W/pdWz9XfVgar9jkGCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpvS59WV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B05D1606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpvS59WV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8861F00899;
	Tue,  1 Dec 2026 12:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127974;
	bh=a1sagziai3QUXAWASd2Bu56/JNazllfqFjVKWza3Wis=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=MpvS59WVXN824pxKt3E/0zrhAcoUDPCFb9TmKRGjm8IFjT4ZMVIisxNhdz95Ukus7
	 J6Inx4/eksXw+KIjI3P7T0GYq7jBeAVoivgl/GV4jfbDZQhF/SaqdM/52mk4NLnz39
	 q+zq24JvyFXiZzjFjVo2/e0AAO6IVsPPrW2hS+ZvZZYG3EDNvVJNCzTf+Zq2LghVEI
	 Zz4E+CcNdYvc+9hzEfKbeb1+7LC5uwi8koiMF35CmBc/uUIzTzQ4Q7hjMxb/dsyEUN
	 rxmA89CzO9h+u9Z1BoGT2FMIVfpgE7k0rfLDODMi9vhfcP/xZeiSilssrzDn0DfkpT
	 0Gph7EXySW4mA==
From: Mark Brown <broonie@kernel.org>
To: zhoubinbin@loongson.cn, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, linux-sound@vger.kernel.org, Li Jun <lijun01@kylinos.cn>
In-Reply-To: <20261130080038.789541-1-lijun01@kylinos.cn>
References: <20261130080038.789541-1-lijun01@kylinos.cn>
Subject: Re: [PATCH v2] ASoC: loongson: Check sysclk in hw_params
Message-Id: <179606579061.253439.7312886559937823986.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:09:50 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1094; i=broonie@kernel.org;
 h=from:subject:message-id; bh=S2mRp/EhwFbzYUIYK73Asekp3B5O8btFTBikmcVNL7I=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59jyOOPS9W7pYJtpE5Vs6p3GET/usfZLr0t+du792r
 my4QsOsjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEo5yR4fVH++ojhba/FH8x
 WbLe3T99RWPetZJDGw7s/bzY7v35Xd0Mf8WLtvz6ann4md6faapSm79NZFrJ+yxN5IXe7909h6q
 36/MBAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 16:00:38 +0800, Li Jun wrote:
> ASoC: loongson: Check sysclk in hw_params

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: loongson: Check sysclk in hw_params
      https://git.kernel.org/broonie/sound/c/1306d7b3c9e5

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

