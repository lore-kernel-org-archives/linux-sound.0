Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902616;
	b=TrCyrDWnceZmaQ31JquDAGpR6Ie8RNX4R0XWoSL2Jp+sJNPBS6ft0n2xhqjSDbjkLdVO
	 ngprJZqHyufUp79nNXM9yXQp3isWuQRJwS5EvbUUebeGlQnofjbaaWUYHruWvwUZ/MJKR
	 uDjpY9WwSWfVv/Gikp3xuTlZoCL65nonnXUwArUXPFds7HyT1fGYajwpBJtHZDEKCDosM
	 jllMkz5ChO+dPtjtOciPv5d8ElDMOdLEoIvYiyhVkyAQunz+5QQ34XFhsYo9PAgAV9g36
	 wcPNbxI6X4yhm5ng2H2HNNlwaGqdrVEqnGWxtbEpGDgcWDEl0enjwBGDxoVy5XD1xfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902616;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mUoZM0uQQh4TbyZinPIFZTjnZr7HNIpY+ZsmJWSWQV0=;
	b=dTb7dHdyrES+Qaf8qZ409q3bas/0AP2ZYOgh4iuj9Vz1c3l4xmZe/xyupmXfRWKE/Uc0
	 LbELcdFtE6QK8bLSgyhCKU1VPIGbJrTj49TQ4qRlp6fKss3OosSfVKUJdjmxbdlbnzZfd
	 Ko7oxC8i2lNUS6DPnmhSFb6rq1RMi7Ic1okN6Hnbg/90Za5BhcWmk5AGsqUquIcel3ytG
	 o/tdl0XvH1i6xdJWa06ToaQv/Rg4+mg7GsMl1eqSkfZlHpCqBesHNWb2nMtX9vffOU9h/
	 OgWS92n38NlPxYkxoQbHrU29c1WMn8iB52wx5yu+P0NTD0dF7tHkQ+aWcQbtivP8HPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0wJiiDh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A48606A33F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0wJiiDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C22951F00936;
	Thu, 10 Dec 2026 11:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902615;
	bh=mUoZM0uQQh4TbyZinPIFZTjnZr7HNIpY+ZsmJWSWQV0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=F0wJiiDhZ+TV2Yn2/B9ePhkaPqz1g5wNMyWssfA2BSB/V7y1x3cbEpKxZtLg7CzAl
	 8URnW7sIan3eDHnc0WLjT/QsD55e5mj1dHMkiaYfO2d09FWYGaCrVWagJpKf87wHTa
	 PLH8LmylGV19U9pSKSDlsUpDfTQEy4ETpH0QzsvdoXa9KHQxxr7SGIdIIAELdpCzAB
	 6GVdf8yEKOhHp4DgI1HldZMBSaiLn4duPBkgWU+G0kr73onmZge0EYYsIbv7XUFE/R
	 3I2a+dJxD1Z5VXsMVSoo89vpycHDlQysuDY2fT+d0IWFQ4URRzYCeLwu0/6rPuBmbl
	 nGlbdN2zuuMYQ==
From: Mark Brown <broonie@kernel.org>
To: tiwai@suse.de, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org, bard.liao@intel.com, 
 peter.ujfalusi@linux.intel.com
In-Reply-To: <20261203070519.3434782-1-yung-chuan.liao@linux.intel.com>
References: <20261203070519.3434782-1-yung-chuan.liao@linux.intel.com>
Subject: Re: [PATCH] ASoC: Intel: soc-acpi-intel-arl-match: add rt721 on
 link 0 config
Message-Id: <179685741486.65207.12005475022270710364.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:34 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145; i=broonie@kernel.org;
 h=from:subject:message-id; bh=4ozCifDVmk238xWOn9O086g5AI3KFEyiwuYFGCb5gSA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+q6yCeTpbNfl2ywj17ntQKjoGUu/ZrXPb1omTF8k+
 ObTT8n9HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI/z2MDM0Xnq45LffFzXrV
 v5z8uCxdLtU3Kfqv9rbfm3itPG/9VF6Gf1qO7js4w89YVJ8Wl98/Reev8otewQDVMCX7Rj2l8/1
 6fAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 15:05:19 +0800, Bard Liao wrote:
> ASoC: Intel: soc-acpi-intel-arl-match: add rt721 on link 0 config

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: soc-acpi-intel-arl-match: add rt721 on link 0 config
      https://git.kernel.org/broonie/sound/c/6da77da52652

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

