Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251663;
	b=F5uJAU+Cfck+CLqT5EyQYEaGgqtYWr44X1d0iQB6s2vuwUstgneGaoh1IPLONxLcf4ec
	 UNLUssUicXcRdyr5Se+F0smeQay+NmzKPoUUSTqtR/GwRwQlvxLFlc5gX22ZntnWtwzrB
	 VHN1I3xY/fGjOqr1Xh1eliLNWNqZUSnqyGySciN7qsRgLfl0TVzz2wDv8cbJ/CvAX04ap
	 1j12eAnsG5Cy6xwSw2B1O91+khkl3SlWoG6vunxaIcKwMNprdH4Wu4Oc0++k4gjFYAThQ
	 OFUOWbjfDVbL3guSWWE7d2AMQ4CYQcVaRdYHTy4xozytkUsujQdxKW6c0cvrExGm7SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BCYEVxVIpm6VzbNoCZkqN4tdQSr8VkOzG3vQWv3ZO1Q=;
	b=DU4dIFaNwZtnOqYz8eaBFFLV/dXFTkg4VXiyLhirAzeuRiSyoRD1A5utf7a6xL5r/VHQ
	 0jWHK8gtiHFJIgXeQtDoQdd0VW88ZjmSMiNMvndM9bbVoiwA1OhReNcyrjfjxxr4dxzv0
	 UlTGzqJB9DwbXulcJTvsXXiRFvGJ7F699b+teo/DCO+CWqrem3Nntg6r0nUXnNbv7qitj
	 ZWnuly2wSFu05lOl9VQHFvO/8qoIeJy6jMXeXafI8PobjeRbZ6UWnFgyRSuELq4oJhs1w
	 u5Gg/RF4jL4rBwVVHhk+WXHY1G4+WM296fsNc0Znj/oWO8P1SNmvgBiwfq2SMsCgGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JURYMOHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4323606A33F;
	Wed,  2 Dec 2026 22:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JURYMOHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FA71F0092A;
	Wed,  2 Dec 2026 22:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251663;
	bh=BCYEVxVIpm6VzbNoCZkqN4tdQSr8VkOzG3vQWv3ZO1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JURYMOHxtFxnyxECWrrIgH61nlsgSli2CStcKJVwGY58OycUV8hBx5xMjIWdNLP6G
	 iPHWSQVQCdiBxUpe6I9Uch4KphkpzqclMfg4zj0L+KzqA8lA+Tnb11qfx9Uok3v4DO
	 njM7qvtdbMGHzuzXXieHvBDVrzqtrprv5UvymUr3jzf8P2DERpTVka4r0PrPebl51x
	 ECx+lpySNuXZOg6h2xJcXY5jwwvjdsQhLj7b6aE7txpSbn31gcLPlUOgRYbbFRYihg
	 V3h04LNGHMf27BRu8GDHM5XygIvgibVZTNa73EMRxjpJx79CtdFIEgo1xUrnFS0W2n
	 Nn3NiMK5V0rWg==
From: Bjorn Andersson <andersson@kernel.org>
To: konrad.dybcio@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v2 0/7] arm64: qcom: enable WCD9378 headset and DisplayPort audio on Glymur boards
Date: Wed,  2 Dec 2026 16:47:20 -0600
Message-ID: <179625164021.296460.11741841288081271642.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261127155520.358909-1-srinivas.kandagatla@oss.qualcomm.com>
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


On Fri, 27 Nov 2026 15:55:13 +0000, Srinivas Kandagatla wrote:
> Wire up the WCD9378 (Tambora) SDCA headset codec and the DisplayPort
> audio DAI links on three Glymur boards: the reference CRD, the
> Lenovo ThinkPad T14s Gen 7 (Mahua) and the ASUS Zenbook A16.
> 
> On all three boards swr2 is the SDCA primary and swr1 is a DATA-only
> multi-master dependent (lanes 2/3); playback and capture run through
> the LPASS RX/TX macros.  The WCD9378 SoundWire port-shaping arrays
> live on the SoC swr2 node in glymur.dtsi since every Glymur-based
> laptop uses the same codec wiring.
> 
> [...]

Applied, thanks!

[7/7] arm64: defconfig: enable SDCA class driver and WCD9378 codec
      commit: cf58c9bc9519563bc429b37a5bc6345428ed6df9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
