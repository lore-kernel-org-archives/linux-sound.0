Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641834;
	b=xzwcYQSfiuTFVGGlktZyKnJ4pWgmrIpRPuJxJDRPO1+DubjF5zgR6Pt+HaK9WBxjVr6J
	 y3Wnoc/pdQU6xLzduAWeCbemHM2KM8dBunilW3FzLvd4yPxAafnFoY7KzHXB2u8O1FUv+
	 5J/F9J2CsKpBdbjQBRIdr7MP8s4Gi9C7o4XRlgrWV+cmgN5PqDKTzZUvegsx0qCaZXHG5
	 Xv0qfPuIzlrUgXYMcgy2rUxd0WzdQG+KekAIsMW6pXnW8rlr9A0jRq+/9fZsJKOrg9grx
	 ohycrB/Ka+4Xo6dfDlSHa+wBQKaypLyrIWO2F5V+MEElwk1rwissPkEaDbpnMQ2Z7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641834;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lNDZng/BsIfYQFbOnKy5xYyQLI/Hh7+nwNBHSzaO4eg=;
	b=Vl/s54CkavqoBYmNDEouwhPzxim+EuAw5Hft+q3YXOZuOO74BNEwXw6WF4DKLym+PnzM
	 8ej83ysebWOHaZHV9V/4EhgoacEffNSY5xeUfuSG/ZTHHgy+qJp33RPzPUjIjx2y8vDCd
	 Q8h7JLpmhSGlAUsNVdG0AjcbMdPYQqUhtZ2pSP2wDh/6fWGMLzcM18zmoTGndxpRzvxpk
	 jkZEdviLD5CFZwhkxuVHHQRbySKgqs6QOUb4CAdZZMWANYwecWzMqp61XO6hoLE4yGW3c
	 V93krJZIHgRZtPe2efhYCL0rZEpKul4JDGCzPPbG3gvp+EUXQwYHXfmIDX5KPVbIqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLO+7h1s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2A6606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLO+7h1s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D43591F0093B;
	Mon,  7 Dec 2026 11:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641834;
	bh=lNDZng/BsIfYQFbOnKy5xYyQLI/Hh7+nwNBHSzaO4eg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bLO+7h1ssVxHYiSsUaehjAfQFb39hiK70gcsWzUHy4aAKyyJ5gmZ2C6REWflYBUoO
	 3+7kRLqP80pZm7gxYLC1lgmyFyE/Sfbr9XbVuQMqKdE/ghwa1mEAO0wQ4xmb8t7lf0
	 DZiZ9pBvNfvpI6HO3zBYOCNe2zu+N+u9dYXCR5TlEFVl4y+3AguUkZhVDqej9WBX7r
	 wL4AAdyBZkS+tMeoE5gcftI3AhiARQsYRRCqEyvUg9Ijs6EYBHqHgePrMwtvCYDlnQ
	 XoP+y0AMzNBYzv/RclOqahdUO+7OqiFUeGrPe2JZ0ciLq73lB1aITVAbHbenxlcDiL
	 LjL4YAh5gHnEQ==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org
In-Reply-To: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
References: <20261201-s2p-v07-v3-0-c6f80695b6dc@mbzuai.ac.ae>
Subject: Re: [PATCH v3 0/2] ASoC: wm8994: fix the mic detect IRQ handling
Message-Id: <179640184637.164407.12061254893212405303.b4-ty@b4>
Date: Fri, 04 Dec 2026 16:30:46 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1556; i=broonie@kernel.org;
 h=from:subject:message-id; bh=WXED5Nm1Z9ABVIH+P8W1uK1GEJ1vuuAZNXTBGW7jCdw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFpqjvvH7r1TWXI+/KK3ICP8TIBt67tZ3D4SGztlxUw
 ORPHrOVOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRe28ZGV7tDppy8+ujwjKp
 bXpzFnfIOCSxW0l4LTm15/ky59/t6m6MDAtdDMSZ5xVdm7H6k8PPRRvV/q396q9soLYkVvaz9L/
 f33gB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 23:25:21 +0400, Arina Kharlamova wrote:
> ASoC: wm8994: fix the mic detect IRQ handling
> 
> Patch 1 frees only the mic detect interrupt that probe really requested,
> and falls back to the internal MIC1_DET interrupt when the platform one
> cannot be requested. Patch 2 frees the Mic 2 short interrupt on
> component remove, which has been left behind since 9b7c525dfaa9.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: wm8994: free only the mic detect IRQ that was requested
      https://git.kernel.org/broonie/sound/c/ce1ff633c26f
[2/2] ASoC: wm8994: free the Mic 2 short IRQ on component remove
      https://git.kernel.org/broonie/sound/c/7051eb6aae00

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

