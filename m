Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654821;
	b=dguBbopwi11CEyy7lplZwPu9mIElFeqovbp4A2gLKiq1NWmeeTIfNcBlUOXjBgauonKz
	 cR8/wjFhX4LAbyAAjfzIDUrx3gwCYRZ/d8YJvVHgOeTyOfNKeR52hwQRvGzkz/PFSmsgX
	 FzKnTSI699XVsCpTwve+dWvTlalEGkHjokw97PVAsI3ZlWjUT+bl28VGViv3RCGGw7/fa
	 PvPLkwNSDAYSyboxOxJUJQAcYAaw2ZUg+u5sFjeUDA7xJRFx3yUovVFAjEFD+YctyyCT3
	 6iWpZllbqBntReE+G1/OtpAx/MqMm/C2eavccHdfpptZzHGzjN6nejgycS3p2QbHQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J5oKn9BYJhfPxwvTW0PiVcxs9gJcFvQUOvxDJZAcVJ4=;
	b=Apa9uNXGH7BqytEuoU93A2WAE/5T72xNU0Rmi1xbUNO51IkcU37/caA/yd3wj/Hv41dy
	 EpfqmfOmWbwCU/UJacpns+okmeci3IXu4+1UO5KFPRezdF8SZOBaki1DVqDwANyZZ1Qpw
	 xOZ2h0pldU5nbO1xZ1M9B3hhDEz4NCUSyMlZn2HoGxjGXpp6M+ZjbVBXD2y6X1A2fhLEb
	 9TkQwrpw8YuDL8BNR9PJueJBQlZVPqDSXboZaYViVH6cZi+5BgfNVEdMWVzdYcxmz7zzB
	 RNz9Yuhs15euWBjDNckDeejwAIyKSagprg44tFCgp0m1sLsWt9uPx17z4DxvXfdI2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6yT13rE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F68B606A32D;
	Mon,  7 Dec 2026 14:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6yT13rE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 074AE1F00A14;
	Mon,  7 Dec 2026 14:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654820;
	bh=J5oKn9BYJhfPxwvTW0PiVcxs9gJcFvQUOvxDJZAcVJ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i6yT13rElxug0AROHUjqGAueoyUPtcgQMtCJ7MXAAkfSqmF9Ry7ybmGMZgwANMaek
	 MGHwVvF46VWfm/jLr43nZwP6toPNxRe3w5l7m4TuaUJLo0Nl5Dzb46/uRyKuA9H9AR
	 awRBm6Dq2AtyWmnKGFQhCNQJsgBLi3AZuWPd4Nx3+LEk5F2v+U5Qythy6aq063613p
	 QKuZy40aAhLEW/BQQqVwtKb5ZUwIa1ZJ5QfsphBN+NG6HiftIyW1br+S3e30arEL9O
	 BTConHgD/V/33d7WZemyHCp+arf8Ue+OaCJgdenMLvpyXSsfPwo7JUvKhEs8nbUdEI
	 lNYP81xY5j7Nw==
Date: Mon, 7 Dec 2026 08:46:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Karthik S <karthik.s@oss.qualcomm.com>
Cc: Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, devicetree@vger.kernel.org,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v1 2/2] ASoC: dt-bindings: qcom,sm8250: Add lemans-draco
 sound card
Message-ID: <179665481774.4041990.4422773451747495522.robh@kernel.org>
References: <20261123072522.2358819-1-karthik.s@oss.qualcomm.com>
 <20261123072522.2358819-3-karthik.s@oss.qualcomm.com>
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
In-Reply-To: <20261123072522.2358819-3-karthik.s@oss.qualcomm.com>


On Mon, 23 Nov 2026 12:55:22 +0530, Karthik S wrote:
> Add the qcom,qcs9100-draco-sndcard compatible string to
> the list of supported sound card bindings.
> 
> Signed-off-by: Karthik S <karthik.s@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

