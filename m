Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389703;
	b=mug/dtER1bHa9V6yCGzb+c/FH1d5km9UyLXBvkihBjM2fKV3OeIGHKVbDQraSAYgXpgn
	 4GR/+Il9BR9sGsa8IkhdsTtC/82E9MgOgK7L9bvVHaAgEtfL/CjY5e76oHhwdaMkWn3iM
	 u7bznWE6oHnLkLVGzkHsEZEbraAY/16JpoKwPk8sZOIb5CGkbsO4ZrOkW4E0J1XDCBC/R
	 AD3uB3a0i1SHcJ7m+72kdezP9rVK++cfaf9do+UetlS5bQt6CFVcAx/s5ksCs8uomGzeJ
	 +bt4gcSRePFZ0ad1ktPXk7AzpN6yQLfK9BRdk99BdiBeCHhm0lskICPFmJaqkDcYa+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389703;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wVhjxr/W6eDAKVtQPiMDPZXLyG1OoC56Rwx5RCgPbU0=;
	b=wNEMZFgueduuQ0T1tpjmnFh97IkvaGv7p8U+s+uQhLFJNEOdkpShiggf2frqJ7lXcFzK
	 C1Cg2PCODqvoUziA6QVsNdorHAlZxxxNWtYkbLKEzmS5JjtT+UBl6Pd2MeLO1J/NML/JR
	 u+B52FiSx/PCtFCYVEcFOrLZB4sOlDQhfpxhD/XP+B9DjUGc+sDVHiB9CJeKPlTG00evX
	 zuHv/SEQO/2+9aZhDLVlIlVIwlhJMgUDhOxO1l5od8m3+nxoMy+T6ifdq4ayoo0JpDdes
	 IhO3M1q///eLDQzrQFI0eJqoJzRTvlBfmF/PtiLxzFepC/qDBsSDKgvBj8cdhHpK5Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZIz++3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2379D606A322;
	Fri,  4 Dec 2026 13:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZIz++3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA2D1F000C2;
	Fri,  4 Dec 2026 13:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389702;
	bh=wVhjxr/W6eDAKVtQPiMDPZXLyG1OoC56Rwx5RCgPbU0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iZIz++3gnMcd5U8W+JPsvkAeCebgmgUEGhih7XKHOWvisM6Y4WOPaXHL3FfzAEkca
	 4/u3v8ej4WkwMTRfOqlcr2OpNBRUI2ggC3pr+MyRUaHqaJyOz0D50rNqnwDZWVrtek
	 XuKBh/opuKkFAQU6ePBTvqQCgeNARbzYpU26dL932gVA3cgVPLfsCzUA44YwKCGPkf
	 BAjMPxavFO2Da2rijQ511iddO5L96159xweDuhH/QZhSTfHQoyIg0COra4XJsRmb5y
	 YgdLpYb2Gi9asOc91GmaVVo0uZCe5UEHEWgiBCWRurRqPAdJRRI8NCUivHIgEWn+yt
	 xg2t2mLUmSHFQ==
Date: Fri, 4 Dec 2026 07:08:20 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Conor Dooley <conor+dt@kernel.org>, alsa-devel@alsa-project.org,
	linux-doc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Mark Brown <broonie@kernel.org>,
	Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
	Takashi Iwai <tiwai@suse.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one
 sound DAI cell
Message-ID: <179638969652.2352830.16626580790190192462.robh@kernel.org>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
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
In-Reply-To: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>


On Tue, 01 Dec 2026 12:47:34 +0000, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> The codec now has a VI sense capture DAI next to the playback DAI, so
> boards which wire up speaker protection need to address them separately.
> Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
> boards which only use playback.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

