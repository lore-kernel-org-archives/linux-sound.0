Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942376;
	b=g0m1AubyhKOXxGlg7tkFGooWSsCmFjY/o+3AOgfF9RYbtzEAy++wviU43/QVr2FS8BOQ
	 6DhoLSEpmPvBqcmyqb6Mrn8TLLXnra+3vZCRtOyzQ6CAF35Zs+mtmjasmt8hL3UQ3X7b6
	 LrKx9MIA2yy5wiqUj0y5jWcN/o7wDVcwDi1vWcd6Kb04/YZHStB/0cj+8e9YGnkfo27LT
	 muBaAF1ZqKojOnBx8DttkvdCrVfd/+fV9fbVJd0oCWRzqB+C7e807xl+EvIZk32Tc38NV
	 jdfHJDmDMwuPmc4BbXmX0CVdHwD2uEj1nHtDjLRubRCswFRwELpcynOk+OwvHH2FYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942376;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=t+L/fgiWtHAyKEwA8yuHuX3cJyTDPEiCryVsWKMV9K8=;
	b=uLRfRpO8ygqoWV+XIbewHtKUVxnfz0VXZpxIuayJTn9Rbx6Ufte38KP8ezAx2MlPJrHd
	 jm1DdzlFtPoKWUbHaJ50SncNvDNFX5WGZBlkRZll7nwWc6NVhkLszFcUy5OWZ/sBoMucV
	 vfhJzBnSsE3MxriSTlx5Xhiqaq4A1TLMtEtiQqO8kFJzz5gsiRokT4oEMwIa3RbqD5D95
	 v5oZ0tPb4RlFhQJodDdt+EwDxe4QUmf0dXJYKfN5TrgEeSWnZ9hqIWoWn0Yeslrfnjx3J
	 PuJpM9X0gcnlHY5G+lU4D4PH86YM8nxyNddPa8jkTYE0lte1U6cYh1HLt/ozvmHCa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxf7MGQ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BB8606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxf7MGQ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C121F0092B;
	Thu, 10 Dec 2026 22:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942376;
	bh=t+L/fgiWtHAyKEwA8yuHuX3cJyTDPEiCryVsWKMV9K8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Yxf7MGQ9LlpJUWLm9qw2fokE/E0vsGIriyed0p6OXCiOghAIePXxuDhER1psdYyV6
	 7Fv5lAOODkl/06VuSePIrPoYExZtrikXkojZ4hLMDVMddz9nQKZORGXnvY6f0zim4E
	 gvYmZXaZp1swsWk16HoQSl3nIOsqdjMZsvpWiAJLV5seONmtjKk1su1YAwxVCieMHr
	 7kmWjAvpymiFpQu+tUlumvFkRjZ3jR8CPhjOPpSb/QG0TB0kx8mSPq6ddwnmMlISDq
	 D1q3Si05P3W2JvOsS6ZLmAEXt3pcGXuaGm4jwbycKmtstq8gmcH+PEz8rd3D+VIgoo
	 xSTSjJ2vPPQZg==
From: Mark Brown <broonie@kernel.org>
To: tiwai@suse.de, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org, bard.liao@intel.com, 
 peter.ujfalusi@linux.intel.com, stefan.ghetu@nxp.com, daniel.baluta@nxp.com
In-Reply-To: <20261209041225.3801811-1-yung-chuan.liao@linux.intel.com>
References: <20261209041225.3801811-1-yung-chuan.liao@linux.intel.com>
Subject: Re: [PATCH] ASoC: SOF: keep the topology module parameter on DT
 platforms
Message-Id: <179692974059.176092.13274581149794507774.b4-ty@b4>
Date: Thu, 10 Dec 2026 19:09:00 +0000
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

On Wed, 09 Dec 2026 12:12:25 +0800, Bard Liao wrote:
> ASoC: SOF: keep the topology module parameter on DT platforms

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: SOF: keep the topology module parameter on DT platforms
      https://git.kernel.org/broonie/sound/c/f89ac7c0e594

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

