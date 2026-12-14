Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336708;
	b=TWL9ksO2oTzKJfogKc0thJ8NwvsXC16vw7Xa8ivadVMeEN003ybKmt21yYeaa1y04M8h
	 toeKyJ6kXprqiKNk/5YE0TE0szlK2rij2ARZh9QBWiKFVWiDrpBPLC3JK049sLWrrZgkZ
	 ceQEnEqqdzfBnlVYTChLajcGJc0tg5ZQH/qvQUJfFyoZPnkIoXp5j+E2Jq0pwvZKl8okv
	 5qqQGHAgZ3JTye/5TtmU+Q85iR2oPU0nBtKAgWpzgRCV3u83igr9HOQahaSygRPA2cDzi
	 oSaUMJtd2g741mcHi5B3xkhgJ+IBOQ5uOd8VLAhAdfyxrGxm6JD7cnHbPKfywVcegzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336708;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gY2D+rocCrHAvl7H2iPUAiUqHTM6m78Oi5KnKgsM1ss=;
	b=eJVUV3l6K4hSpOinL8l7r8sGsJo3vPajyBHyxGbIiw5aRwdPAXkcev4DNXuEIZ7gtGCK
	 NB27YnreKV2VCopha0khPP/WRdo13IZhHxccEhKAgdX0+Impy0Bzs5hCQgX8aIjBPe8AP
	 zFVp9q6uvZW3QRfISwDJvMnBVmD6ntcLJoP9IG1PYyeqe9EvebnIhR9O4FV8+2X0gb/tR
	 bB/jpzllcibEvzWTi5y6ZV1CGhc7Ntomf6o08QNLUgXYWgBK4FqHVRrF6NwIol8lx9a4S
	 A37Mq0kM77klKfrT023FcY8f/d3WujuVMhtT49KqpLRMN1lTlVQdETarTYoFU5rydSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mygi/9Pk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2BA606A321;
	Tue, 15 Dec 2026 12:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mygi/9Pk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99A91F00936;
	Tue, 15 Dec 2026 12:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336708;
	bh=gY2D+rocCrHAvl7H2iPUAiUqHTM6m78Oi5KnKgsM1ss=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mygi/9PknxkWtewvlgzOP46u8MYJwsLZ92MhNcTXCmtAk9yQV+Y5/hqFKJKdlHE76
	 6D8HnH160qiYjtzmi+zyXy4k5e15gq5hdhGp2BYuCn8eesEkFJkYKQZCl0uPmSKrKM
	 4XH2zljKdYnuam3e6tkfUpuNXr+EJpsDtmg0D1+DSFCjUzaaMH+Y8mDdG6bgX8klqa
	 SmjynY9XJxPeiIJGeGCVMs2UBAq79ZAMsXxJ0CypLfGYjqYgw7JQRamDfRwJJBZcMw
	 hqbTSIbe9O92llz4aGtvxBTFrSZEmsn4uVVq3YfNGh4/QP5TFIj3VW20BDCyCt41wg
	 7ymzcf5JQaieA==
From: Mark Brown <broonie@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
Cc: peda@lysator.liu.se, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <57193486FD5A0B10+20261202020650.2641016-1-tuhaowen@uniontech.com>
References: <57193486FD5A0B10+20261202020650.2641016-1-tuhaowen@uniontech.com>
Subject: Re: [PATCH] ASoC: max9860: Disable DVDDIO on runtime resume
 failure
Message-Id: <179727434454.34690.1075895890409479635.b4-ty@b4>
Date: Mon, 14 Dec 2026 18:52:24 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125; i=broonie@kernel.org;
 h=from:subject:message-id; bh=UfCn9azgDQUCFFKJWL1MAQkIRzVZ266i8csFuJhQLlc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV9RofVk5Xnnvxv89O0wUzA8/+mMwuuvb49cQ1Rs8UH
 n/3OL72SkcpC4MYF4OsmCJLXBb3y/qS12v4Di5sg5nDygQyhIGLUwAmYqjIyHB+1bQNMXZJU39+
 1yhSmqLkWSyoscn53easI5V/3De82cbAyPA3WfpM8TX2RKcrX96+ca8JvnBDOTAjtnC2CntXxbN
 iSz4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 10:06:50 +0800, Haowen Tu wrote:
> ASoC: max9860: Disable DVDDIO on runtime resume failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: max9860: Disable DVDDIO on runtime resume failure
      https://git.kernel.org/broonie/sound/c/bc185ed715e6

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

