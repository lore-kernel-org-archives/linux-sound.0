Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249171;
	b=Sm7AjaKB+FjLP1WFSnup2206Tq8P4v+HBzMXWJcuIl2YgL55t4HVrnMzO4n84bj95043
	 rTgz+xfMSkAJ+g/R0MragdxaBO0rMDs1yKlD6skV9+CM3Vap7rJwHtIGrUf/XUrJyfvYj
	 Z5/XS4In4t7XD4IXUI0Se9evYMMk6XzR/+SRzexvAf9ccfnip5mcVDb/5fw+zTFDj6A3C
	 44Kh7S6VLvChY2A2kLpq2QTZvecSC7CTugZ/B1bjWIO5A5LEr3nGnYCnjsr676eX14nAz
	 Ihx7lMTH5dyAw326R+C5VtvSKDEzWAgjADeupcBgeDH8mvyHqsTdu9l7P0ycj6i9wmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C8rEmV9fYvFSrNKSgW3x/Virrrse6pTnHE1gwPYb0vg=;
	b=tWpl1nWNLHbRIvtADXwNYEqQbI6e8M3wheaJWUkru1biBLahJnlHZI/7lYRbXmeSXDfk
	 KbbUaMDkAlpXmfjVVZlTXQhZAzRxzor2fDEWN/MKqHZn7sQES9K6SHx3hv+VL0ZgnsEkh
	 bNGTi4w5wo9BWSEprBoYQQU5IQMNXD2GB3yem5/JGu7l6YTpuJAWqmWhWwL+IDiRG/tJD
	 aBg2UaGw0iCJoD9hWWzIn0geCgLrm5a5nBAFX1bUJLXitGaoqE+U/4bjdondjNz9OdXng
	 1jl8H4SAXv/egl3J0fW32iB5RN39ncxuf+i5y4wN34OV3RYDWizjjfa8QiVnISFkC+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQOM4FyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC451606A685;
	Wed,  2 Dec 2026 22:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQOM4FyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE481F00924;
	Wed,  2 Dec 2026 22:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249170;
	bh=C8rEmV9fYvFSrNKSgW3x/Virrrse6pTnHE1gwPYb0vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQOM4FyAGR+JDjyoimWuf2eZQcwR3SQZt/Yhjr36QGM031mMTYwGB4ZaLazdurEai
	 74LOK30Ew8j4kAd0nuMDVaHYoqhfhlmlaDV7I+dhU/Lk7fxh06yx+C/jKYySviwT2F
	 8Pa5aJtuVLPu8rPSbt1nR9ZSqda4SvG0fMQETzU6lyLp0ZjseFH7eeVAAuPwvzMdWu
	 gfq4jyBRW02JVZ6zrFWEoRcEXtLfySvGkGZ8WbQLkut12a6Qijm7Ma5tBogZyGIUz1
	 njkhDssTyfCphq+YOBjR+TcC+cd6V4osaFBH1YYVzzKnhJY7GQPtlMK2rbSqKMCBxJ
	 LpW+4i2G5r7lg==
From: Bjorn Andersson <andersson@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: apr: accept packets without payload
Date: Wed,  2 Dec 2026 16:05:55 -0600
Message-ID: <179624915613.215017.13280669654187670118.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
References: <20261201131537.161860-1-r.mereu.kernel@arduino.cc>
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
Content-Transfer-Encoding: 8bit


On Tue, 01 Dec 2026 14:15:36 +0100, Riccardo Mereu wrote:
> The check added to reject a header larger than the packet also rejects
> a packet that is exactly as large as its header. Such packets are
> valid: the DSP sends events and command responses that carry no
> payload, for example ASM_DATA_EVENT_RENDERED_EOS. They are now dropped
> with
> 
>   qcom,apr ...apr_audio_svc.-1.-1: APR: Wrong packet size
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: apr: accept packets without payload
      commit: 4fca1bf7c92486f36add6186bc5c9619d68e56aa

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
