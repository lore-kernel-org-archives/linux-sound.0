Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126550;
	b=1OzKUEY+qWokYW3dmKayaLnJbJh9hz6o9rcUFh6krQyriTwkBaf/Dc37vsROssMpnCmD
	 RGmMQBBnG989G0QoRE6ERsB/QnEc9Rs4ckyZa8QHfWGOUwkVS0yVy4m4DMIASOTMYZWlS
	 uq17LuUYmp9BEtdg/s6NPH5EXZNqqdIBkzVDv9JhCGHh8FfymM1vqOiZ0V44TQAmDjEnf
	 PtXzzSV5V0mLIWoreQ9Y2FcIwC934FaJPcW4u9dBthg59LaNz1g86YyV7A5yC9iC0YFzU
	 Z8FNm1OOn3b65DOnNz13YWxl9qbPfrn6N1Snx8bOWhpFVPxkvkC7+VQ1QQlkDTramlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126550;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jfFojdBNa2y89m8kK7lvC+AH/TNlFF0EqJGNx944dus=;
	b=LIHTqqfj7PY9XFNIyPraNQ+X97rFshulGS9bddqv7aR2CVL3TUJmNJP/X9NzIIoWaWTW
	 Rpzz0Vwjdo+puXT00d2kOvaYMolmEsSscG7rCZn1BcdmpEYINuzrGc0wDZgxy66spwTqk
	 SsLqqoqsIuZ4L/tvJdbdsn5bl6rp4EAw8G4M2K7jvuk6tyuKzfdtqQvfqBFZWZ/sadCUz
	 G3KLqI75X93hFrnCkIkBgHKHuTztHbZcb3O8brtb/ztslJuSPfFhwDEgVkUa81gkeb8Dd
	 Phu6bstfQmcA//l9bXSyO/94jm697lqukfuOKocVJ+M7BIaM1PGi5dORMBWtoS7dUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZJxkutS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733A3606A320;
	Tue,  1 Dec 2026 12:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZJxkutS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEAEF1F000C1;
	Tue,  1 Dec 2026 12:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126550;
	bh=jfFojdBNa2y89m8kK7lvC+AH/TNlFF0EqJGNx944dus=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JZJxkutSNeMapdGS0U0sXnPl2s5zq+veSsfdmvhNrETmLClAjo+K8fHwMGttHzYHf
	 fXRMxzpt4dGYGiGy/bMD9Ua6/PUdsrx1h7VxTnH24t2BMdBJG23D+Z+kntYBuXnFPa
	 GxYjiPCVymH3q5RdvuNOp9tHS5V2zFX4mEApcos5ffOPTciDfTnzRuurdMc9wN5u6c
	 /H66jndveG1ehUdnrSfQQ2SvTC6A1GQKgI546YKgbpYI+TP1l+Oz7VYh3mVAVb7vsk
	 Tem72Fh5vP8OSBQnMWfS9+F+lXuS82RggPQeL42jJtOA8LEsd1fZ9xS1KqfLqP7tF0
	 J42CJs3i5msqA==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
Subject: Re: (subset) [PATCH 0/3] ASoC: qcom: sc8280xp: decouple Arduino
 Monza config from qcom,qcs8275-sndcard
Message-Id: <179606624050.253439.7288786545989325061.b4-ty@b4>
Date: Mon, 30 Nov 2026 19:17:20 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1705; i=broonie@kernel.org;
 h=from:subject:message-id; bh=3vjEI/P0Koz4yMMhZJQjb6rOAjx2cFBq5V38p0eqqVU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5tgeWTAwS8tgyueDN4bopus+mPOV5/yB85Z130vuu7
 DzLVvIlrKOUhUGMi0FWTJElLov7ZX3J6zV8Bxe2wcxhZQIZwsDFKQATCZdnZLixkm1O0/3O3xNn
 /45XdA17JrmZIT58st7LT4XrH0r8Ccxg+KfYeVs7ovYFm1jel0/vijwv7VHS25DYuX8Pb//M0pn
 HTBkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 02:20:11 +0100, Gianfranco Mariotti wrote:
> ASoC: qcom: sc8280xp: decouple Arduino Monza config from qcom,qcs8275-sndcard
> 
> Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for
> qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
> switches, DAI format, and 256*fs codec sysclk setup directly to
> qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
> compatible already shared by Monaco EVK, Monaco AC EVK, and other QCS8275
> carrier boards.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/3] ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
      https://git.kernel.org/broonie/sound/c/bace70c91d6c
[2/3] ASoC: qcom: sc8280xp: move Arduino Monza config out of qcs8275_priv_data
      https://git.kernel.org/broonie/sound/c/9ad29504a610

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

