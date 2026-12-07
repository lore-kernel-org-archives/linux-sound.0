Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654802;
	b=mZsAYGvmA48XDvk6WN7Den3MHiiHw2n542x++1KnPXpNkuj8kY5BzPlR71ToI2kT997m
	 Ra2it276XQrR3xWP7Jg7XJ5n1qPxBz9DFUru/RcX6Dr+pMZ1rlDQhLmP26E4yfdfsjunq
	 p6tj4hOuqoU9N23p5cQMspIyvgi/iSu++MnbGrKz3bVZ72LjLnso63zf0J6r3eDF3qqWS
	 GsmN/SEKF+Qi0/gfiNQrz3o0JKRvGcVmH39ytMUUBCJz908l9rdd08IDW/Six3i2Ldb89
	 hpjFopDqLyJzlB34cnXsOiyb3Ja1SikLtIYuqe4b4uXNNaYgScEbjinmC835cA38kAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654802;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b4sCen9k0SW+vIc5XrbQ6Msx/ZAq6i2N0LGUnOGHI/c=;
	b=a71rAPT++VcA1hJbfUH1bGXWSfaNVSCjWY8A+tuDdctBtEpsw9ReO4c9U6itnQ9AKy5q
	 F19gaoW34mtSj98w+UUelCwea904KncWiKgtDJGriORSduae+7tezZ0etihCO3DkbEEbo
	 IanPTcT39saDz10Sd3vS9X/iHY2SNzJYvIWQ5Ntn9MGq/XgPdBCsLmzEPT5Pif5cS9Hcn
	 axrS85w6WejXZWpxiwTku1W2H9rL72MkDmld49T7DI12Z+Rcz9K652amH6WhYvj8XUQgc
	 huVsW+fsXiIn9NI3ESHIm9PBRZI2HDJUH+vnD4UlMFMImSQEeSUTOpbU5TWu4PZZsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8xNSesd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F62606A31F;
	Mon,  7 Dec 2026 14:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8xNSesd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2867C1F00A11;
	Mon,  7 Dec 2026 14:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654801;
	bh=b4sCen9k0SW+vIc5XrbQ6Msx/ZAq6i2N0LGUnOGHI/c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z8xNSesdm9hLPuN/oOV89+4DNKon2ovJOGwlkX8/8s3opPX+zsBUZ9n2A8NQvpnen
	 UVzD0hVXFO0n1Cjo+JWfaOJwrvZMQuxpWiSeptAjpRYdcd9y1WjroL/tyDaQ5enUfb
	 hc4fp7cvOWUOR3KYsdAN0r7vjI4qu0Qe12FuVgObYEpoH0vl/MI4DsMpor4nnKGgK7
	 +1HgNBi5v1zJVnTF6diypznlUvr+68g5bIzgh5ntLm6E4rsJUIlWxgOncIgzV9zlbP
	 5q/iflHaSPDVsW4JqKF6hoAOWVDNV5++mgzUj9Wo7ETaWGlycW96GqnDPBqpyTaxnq
	 qhMhaxqfvx+Bg==
Date: Mon, 7 Dec 2026 08:46:39 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Takashi Iwai <tiwai@suse.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	linux-arm-msm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH v1 2/2] ASoC: dt-bindings: qcom,sm8250: add Monaco Draco
 sound card
Message-ID: <179665479860.4041346.624840702312431046.robh@kernel.org>
References: <20261123073459.2361169-1-karthik.s@oss.qualcomm.com>
 <20261123073459.2361169-3-karthik.s@oss.qualcomm.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123073459.2361169-3-karthik.s@oss.qualcomm.com>


On Mon, 23 Nov 2026 13:04:59 +0530, Karthik S wrote:
> Add the qcom,qcs8300-draco-sndcard compatible string to
> the list of supported sound card bindings.
> 
> Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

