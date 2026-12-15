Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337668;
	b=A4uzuqHkkjbjACf173g+CX9lekerZ+OBbVbqv5GkcdtG3cwAJmhjItBfnl/A4Qx3ECAx
	 3akvOl1rKwLf5pSOiC2BeuFJTFutA3N+SePMlu/5REbcznBAFwPxUJoe0i6Zx9KTAu3mz
	 SifI+CoSQtdnz4MJ+kI6oEYehUZj9m1khYUjWRJ2bNy2LzLoZFU85gM/s5Y+sLB7NLtFB
	 k2uH4KqqR4Kam9/QzwrjZoF3hjgHNh/PXL+UisSggXvPcZxAYoFG6YbTreiQdWJURSMq4
	 RZuwm+Vi1JLHqZNQ00cq69DXiWVPjOtZRzM+7c7bMouB/FoQZTUloj13RmXYW3ApQCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337668;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hBeQLSudWGjkjpkWsuuWacftvo1Vkfkasq3TqR1bp1c=;
	b=wg4Qy2vaKNYtXjgic3wMHvvIKywWcwekprwPMd5flod1GKf4O3Kvzi4mUcdghTMYYjFF
	 eufDcawv4z/2NKZYR8Xctxx09yt82rmpzSBkjArlycQfE8GIeNL3Ym8uZVL0aX2ObHgEi
	 gJR9o4XNWUdwHTlzgMI1yXz1QR3eEHkQI2/jnkSZbIFd13g57fyCeEbx8Esv3iWKjvwda
	 y2kCA+VuIeh0/KUuqMXQPPgXaDN3RW8QWJwIBayl7NQROy3OFXdXigLBcN4tJBYwV6lg8
	 3pOFpz3F5fENGAuD47a+faW+eWTE7DEpNVpNY37VjMIW74aXWzaExcdMnPzZsHrVlmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIjRW0af;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7652B606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIjRW0af
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FC31F00936;
	Tue, 15 Dec 2026 12:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337668;
	bh=hBeQLSudWGjkjpkWsuuWacftvo1Vkfkasq3TqR1bp1c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hIjRW0afOE4Tf9N16OLGAA444o5GFALuPZhTb2VUzZnRm/Pwzs+GdgYoxjLXOA5o/
	 7oH+cUnerIN38OA9zCAzyj4OYwHuNrKYXA81cDTYnQSPIUV4/TQfmN1fnUISI5VFDm
	 HucoKrnGawx9Fh0iWInnB0glNh3wBBKWISPdSqFCJU6HAVCU97fyy6Ykt0BKS+QFfa
	 /kiAObF3MMCAnl+2cOdbc3VU1trPzC/3Ip1wERlY58zk7xc6WBn2ivoxOzOXJ+DiBO
	 daKqMtqGQkdS4gWQVWyUo1Tj7OoP5OGBKQU9CsOBgxYHmXSPR/KjBIBRp8HhTrKmOc
	 xxybz0NiyjBng==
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
Subject: Re: [PATCH v4 5/5] ASoC: fsl_micfil: Hold a runtime PM reference
 in IRQ handlers
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
 Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261211114602.787526-6-phucduc.bui@gmail.com>
References: <20261211114602.787526-1-phucduc.bui@gmail.com>
 <20261211114602.787526-6-phucduc.bui@gmail.com>
Date: Tue, 15 Dec 2026 12:27:42 +0000
Message-Id: <179733766259.5619.9751930454492429859.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=845; i=broonie@kernel.org;
 h=from:subject:message-id; bh=VQIQsuz3qjgJ8SYJxX6Gtqj2IhjC7qRsD9lQcqYE+gU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVjew1pSfXRixPWOF73ixah/VGce/GR8stpWxc/5UVH
 D95K6e1o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPJrWRkuB03s0crr03Qsk1G
 tN0/veP53F17b/ZYhSvs+M+/eKtcC8M/xZOyEU+dklvMDsYopdYI/XwWyVfaKdndqibi5rPS5jI
 DAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The MICFIL IRQs are shared, so the handlers may run while the device
> is runtime suspended, when the regmap is cache-only.
> 
> Take a runtime PM reference with pm_runtime_get_if_active() in each
> handler and return IRQ_NONE if the device is not active. This also
> prevents the device from suspending while a handler is running.

> @@ -1408,6 +1416,11 @@ static irqreturn_t micfil_err_isr(int irq, void *devid)
>  	u32 fifo_stat_reg;
>  	u32 out_stat_reg;
>  	u32 stat_reg;
> +	int pm_ret;
> +
> +	pm_ret = pm_runtime_get_if_active(&pdev->dev);

You need to sync with the interrupts in system suspend - it calls
pm_runtime_force_suspend() and marks the regmap as cache only.  If you
force suspend then sync before marking the regmap as cache only that
should do the trick I think.

-- 
Mark Brown <broonie@kernel.org>
