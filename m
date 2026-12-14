Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271420;
	b=uixNr93nzCuGfaNW1P62uO88b50bbcRVSbJve8BX3J8tFETG5FhiYcJ/inihUCZEzW/3
	 5ir8PjIUG/glQ+HXUGCq7SPotx6JkmL5CBr2f28P1MQ7QRMzfi53J2FSYqVvIFwaTdA3T
	 rYIPL+O/KFLOzupiUE/B+cGvSWLq5vajgyWMWPHygXMzECYCZqUDpGObPKIDrjqm/LpXj
	 84zOFn9IpybFgw8mBtqXghg1fO7NiTWiHY8b7LRpV72HJ2pzjMpl+KN85f2S3K+v50hYM
	 QTYNhdP6Xoj9ZclhRXPF1SbIDfWpfMcXjECgOEA8ILR0JZiDNN6DDHHWIHxBatO7Exw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271420;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UbKGBeQAfZNJ2qNNxpWaRbgxq+oKoy6PHmox+fjvWxk=;
	b=Ky89nIRw2slul46eqtZ1b8iHOZfRLLevRgr/Nop6I3CsmtNPjCvZNkER5fB6q5e0sfNc
	 7BASgHStBV4aJGptTYqmnepfwKg8Yb3tT6tzBOeWRE86Efr6oGclSRYPMmYn4vzqeCDUR
	 9zWzx5/Inz9L/PpVCnsJWg1R+w7mXN0cW8Y55L5mlZq/lKq2JbOsfZ7kO26RVIkAQCDWh
	 ER7BeCGpuOKj4zTmlcf/jpo/rVDLVde6ezCkvKg+nw9QnWv92v+QgozC2+ir2Xxfx09fr
	 HFhDwnZ08PkoLVQF9t/PhcoSKW4qF2ici++qTpeDCnjqM3S6oUkxtzw67sIuQMFG3OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezfzR3EF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5C3606A31D;
	Mon, 14 Dec 2026 18:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezfzR3EF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279C41F00936;
	Mon, 14 Dec 2026 18:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271420;
	bh=UbKGBeQAfZNJ2qNNxpWaRbgxq+oKoy6PHmox+fjvWxk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ezfzR3EFKMysW2+K9yQlY/pZBKYcO4ZJo5qKSpyN4XmNpaaxYZm5iWoTWZk++hoq6
	 KTHAvEKtKDUFk7orLTacAuLhwD0ozzBNEUUbqRBcbZBqtq2ggxCsWrOW3n+pLwNWRd
	 Lu6+ajzy9qm7mezNGOJzvPsxajpr5xln3IWhPSKwAxkF9fCoZRYKUyOYl04AGs6i1/
	 8cBYwtwAqeBuOlaTzZgvRXnGehz5hWv0qelQO0DIkT5B0J/VzUKJkzX06xSswkvq2p
	 O3kF1vfNFAwEEH6UttOeff39qo0mVPAogEN75MA2fFr0fzpnANHlZ6p8wNUKXKSh7o
	 nOoznBgJ18R7A==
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
Subject: Re: [PATCH] ASoC: mediatek: mtk-btcvsd: disable the IRQ before
 unmapping
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
References: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
Date: Mon, 14 Dec 2026 18:03:35 +0000
Message-Id: <179727141563.34690.247115751845033913.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=856; i=broonie@kernel.org;
 h=from:subject:message-id; bh=BcOD91o9ZW+abkYc7RsJr5fvmnZVPWAizPSVWuJOeVM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9Cv8ipaw/3Nw3eqhF9fqUP5fYNtz6fo6c5VVWj+j/
 px/J6nQUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIn8fMXwTyPyUHVgV+7sGz/S
 7L1XXr9x7WJFu+SpE2+O3GbhNVLdl83wh+v7yVebDutwaSj9zLsoYcDZ33c3k/+4jrLBiUvnD+/
 4ywoA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> mtk_btcvsd_snd_remove() unmaps bt_pkv_base and bt_sram_bank2_base while
> the interrupt handler registered by mtk_btcvsd_snd_probe() is still
> installed.  The handler is requested with devm_request_irq(), so it is
> only released by devres_release_all() after remove() returns.  An


> @@ -1363,8 +1363,12 @@ static int mtk_btcvsd_snd_probe(struct platform_device *pdev)
>  	return 0;
>  
>  unmap_bank2_err:
> +	disable_irq(btcvsd->irq_id);
>  	iounmap(btcvsd->bt_sram_bank2_base);
> +	goto unmap_pkv;
>  unmap_pkv_err:
> +	disable_irq(btcvsd->irq_id);
> +unmap_pkv:

This jumping over labels in the middle of the unwind path seems
excessively confusing, if we need to do this it's probably better to
reorganise the order in which we request things so that we can use a
single unwind order.

-- 
Mark Brown <broonie@kernel.org>
