Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648027;
	b=RibHQXrtl2JzR5i8r9cb4yzAaG176jsR9NgBrQPu575PpNZCspTiXGfooMqNQnbwhzVW
	 fXRt66U/VPKDse+MtEyRr6U6Fvn3Q0AZ+Ff41EGTv+qqeh8x3BzGgCcRMZl9ZC55vROO2
	 kIWtIgOcN0H7tfbvrOFOY1wtK1YVvlaRruXOgpUAKDagatfLp9XsJCC6GMJTO7G6wK2T5
	 /y5hQGSANe4Q14IM9+mNVm0KqkpOkgehOoHfF9SKnydxSmZZe/m+QalS1zWnYzzOqKUiR
	 nbVnwuZdAv54ntJlycNE15lCAVwI0sdcQKFDJgjjHwc0D1ENxdB7gDX+YEHYz5btv7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648027;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uuL3wZJ4hHZdXMwqsz3L2Ejxs3nb77IvY603zphf/A4=;
	b=ueuiFabwO71WS67L/tGGvhMxvyhawPwp57Sz2Z0YmdAlhKg2cZRLxMgogbwrK+bj3n3e
	 3xK1j4GhPzmA3wLTkBdoCuWjEJp0E2k3XNVS7fZc013e4nWCZGPUjAZs5KtbAJh3iMiYI
	 BtEbO3Xg/oBBGFSery9lkuRDu7uxGvrzfqiQOoKzMlWKtpZP1gLKtTz72phf1ULdam5NJ
	 hQ7lUcY/ztpbTJulP1HghQpuu2e7h8sgb3b3s1FLkGr8qVhqOf74umMOMYvRy8iDwI68Q
	 Krkj0E8LmV1QVG8CztZe819eUhdiNSH6rCGyLBRUf8t/C1lFSetFwGWjQgAy6MAercg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtjMHVeq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02173606A322;
	Mon,  7 Dec 2026 12:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtjMHVeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727801F0093B;
	Mon,  7 Dec 2026 12:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648026;
	bh=uuL3wZJ4hHZdXMwqsz3L2Ejxs3nb77IvY603zphf/A4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WtjMHVeqf1/NbrXc/AHdu7sb7Iqo3mR3uTUxSUw08mIWJvl62x/TmqatTpxRzxuo9
	 PYU3i7Fbr2+Gkbwucfu5FT7Zncz/MJmmLQBG2+9Y10YuoeOaME7TPMrXSS1RSBeunB
	 k8yNYIOy+uwAgqwmAGIObKatWD7lTjO1gzKjOICiPb8uB1RRz3PyAnVLeO77hLIbkR
	 BnxOCMk1+/62J6AiK1avMW7t9BzpfxVMnwgEn4fVZO3RTftiNu98qE4cMDCyuvRhYb
	 MCRwDDM/ctj8sphh8wn8vAGZoqvU2WiS6vgboprQD328WwY3+063VWo+fmj+kygu+I
	 OC9oHvZuuoehw==
From: Mark Brown <broonie@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <37A15F4FE6EC1867+20261202025042.2663538-1-tuhaowen@uniontech.com>
References: <37A15F4FE6EC1867+20261202025042.2663538-1-tuhaowen@uniontech.com>
Subject: Re: [PATCH] ASoC: ak4458: Handle errors when setting TDM slots
Message-Id: <179640293367.164407.17870978825591421862.b4-ty@b4>
Date: Fri, 04 Dec 2026 16:48:53 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1115; i=broonie@kernel.org;
 h=from:subject:message-id; bh=H87MrMU6XitB3qf/PswTR/7F0LQDVK0IPEfI4+hn+Zc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1oSr/NL5olLXOrXXfnGq+hbHcL7fetnm1h9u3S2uf
 XcubaVmRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaytYCR4Yt83VrPC0nP7n/5
 pPapX2j5vX49bp1VvfOWuSy2F1cunsHwV+LULs+5Ne5pKX7fJ19wOrLPS+mHhu/1vcEqwbs/35b
 4xwIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 10:50:42 +0800, Haowen Tu wrote:
> ASoC: ak4458: Handle errors when setting TDM slots

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ak4458: Handle errors when setting TDM slots
      https://git.kernel.org/broonie/sound/c/68d4cf8c31e8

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

