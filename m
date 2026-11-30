Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126539;
	b=akmDDjizdlHxiaLFhOPrkE/B/qFEJlkWkQy1d6gEE3+G3D3J20k5acrcS/C0qQdPoCRa
	 8GKFhu+cG8pCwitISEh4hOkc54JnUWmWdDXliE0rVHKWqaB3/Y7+e6gD+6RziWizjkJnu
	 CTkJsSfqWz0Y2eY8Uz91vUVDvhzlNjO3X9sAzzUu5uP7cXIER99jB7vnks9dc9y1X3m3i
	 +IGlmIDW3Q1Cm6ekcNF5IvdAzo7s+9rN2eDVJruSXlNE7G+fnvW+pfgQncVYR8sh6VKtI
	 Mlmoz+NxAy+U+2RTMRgM08zsk6EYxk2kKLvPolSLBftlVUxSbxsOr/0z/5/HmhEVyXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126539;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MLCS8GnFke82KATUbGL+axzAuM2pHCzVksf5pljGvd0=;
	b=augBUgp6iNXsMDxydjASyRKAcJhlTgttO1rZMVLKu8ztaSnpexCKZgAWQ+qia2DRGc9+
	 +FZVowYJ/GlW/G+bkhbfdtFoUN29HyRSGaogpRE172jkHPJnHMpnpbFIKKIFrH0YUXrQT
	 4L0akhjkd1gFbhkijNEuXgnMyzc3DKd3aDDTCD2LPugzq/EIS7Ml1SfUsEUYgmZQqZ9P8
	 rRhMWaAJSKWQ2T/zH6rbTL44/DGNIjPWayqOAI7tbShA0Y3AEq3r8BfzZuIKR71B59y1j
	 zs3F1qjj+XuGzef/jRuC8TIj/Qx1ao5ddT2E/lgsnzXNiVin1+ZtunpheNxqANm9pbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTyGE7xV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00486606A320;
	Tue,  1 Dec 2026 12:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTyGE7xV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17631F00893;
	Tue,  1 Dec 2026 12:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126538;
	bh=MLCS8GnFke82KATUbGL+axzAuM2pHCzVksf5pljGvd0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YTyGE7xVwvJ1NFlzxuLg1xtQ+9g3uqVB12KC3L5VDy5eVPd5UBh+pKT72zeM5xG18
	 Qb6eiZ0MLQ0TPQUQTkgzDVSdqhRs7RdpbpmEms/SswfZBdm7T/Nhc60hypwZO0QGuw
	 NYM9M1bT3ptK8dgljdBvIbCV38EjbRjD8gm4PdfhS5HAElZKYpuppxnrqKHzwrsWoW
	 aRorhEcAKszYmdkcj8eP7DLdFnn2tjIBwfSPcXC5PaIU8+QmV3z4mTpsXd0cHfRLAl
	 KXA/7NObMrbrLIIc45g3Q0mV72IoCx2KGqwxnHm7iA7Ek1h+Rt1NGf5WoAaio8svwL
	 lMqhkZ+cdkdpQ==
From: Mark Brown <broonie@kernel.org>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261128205832.18165-1-jrodriiguezgmaker@gmail.com>
References: <20261128205832.18165-1-jrodriiguezgmaker@gmail.com>
Subject: Re: [PATCH] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX
 D8WGKG
Message-Id: <179606830680.2325516.8875277522657994650.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:51:46 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ALxrlmeKKpQgYRpKA/NDDdtwb7GsysseOYZF6mB8oDA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tntsFe67o3J6iXRjVHx5lPiXre9dt6msVlQ7+SMmp
 tTZXlivo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABM52MfIsJXDLFL22Gqrqby5
 uo3z1Jva71ZVMvV8vyFksWSV0Nxb8Qz/a6YVry3N4M2b9vVl1nJLbonVzuJNNc8dDzZMvDnBpfM
 gLwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 28 Nov 2026 21:58:32 +0100, Juan Raul Rodriguez Gil wrote:
> ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
      https://git.kernel.org/broonie/sound/c/6112677a4669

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

