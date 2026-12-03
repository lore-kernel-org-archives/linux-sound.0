Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336674;
	b=PomApuKdjCbSLoE7uhLaTzOnjxl3xy6kI2WBN1ul/Geiz4nyS22/IcmfO62S7kI8Ojn0
	 bNlbqUOwGHEa3Luywl3R+Z5anx9RGzkHmy4h+L3E4GQXUeYQPvK4SGRZpZWXY63I1vqOG
	 qhDQfqQ0Y46lO9jcGsA685b7bkrXq6TE4Zd1n2VunCmWnibvzY65+pXZz2epOlOo+tCiO
	 IVMN/+J3myZDPCTA8xPlMPfJQCensp4hpFW3oDvWE4Mv9JFkka1h8nr27Bh+rsDaIwlyi
	 G95VCTYgPk8vr3EPP4qwM9i+OAah0MtwtQYhkrKgwfwHnp2HANmonOGg+JlusHhpPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=npl74xBPtx5ohxFEtQTkL6PF3kVsjh1t4jK5CtASByk=;
	b=JT86icDm4mX/U9qJBd22Tu1JA2MxuW8HQXqPp1Voz1GVQD/HE0/VhehAiRgB256CsVvc
	 0iI8pt0XVquXKK+H0AevqORgGrJSCNAStw96X79/+2bVy+Io/JwF17Rfb9b0aeEqty3Iv
	 uTZ08WoOtmuSZo4Vdfpn9f60y/5NXHxhqu9BQlNG/Rcx+k1Jq2rJN3VmTJt++XeCnaeQe
	 gmt3HPEqN4/pcwsUCI3bb/oItk+Afba4xWz91upswAPwngUYBot5t0UFfBGxn18st8XO5
	 dpLI8G0JIOszg3Jb+NKSEu+8c8Bhr7+qftSXmfS5f6YVqCfXV7lyT/ADg11htyuMqJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoIIemoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AAE606A322;
	Thu,  3 Dec 2026 22:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoIIemoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370131F000C2;
	Thu,  3 Dec 2026 22:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336674;
	bh=npl74xBPtx5ohxFEtQTkL6PF3kVsjh1t4jK5CtASByk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CoIIemoVF8UZJlWUgX+9Tl2RC6PHz9KvAfZZ16Iq8SW/kN7A/qDHcyMetZ1wGtCPL
	 lw4QSLUDbzUuVtWlAn8LCDlJiSLDN+WYIsLKhNhgT9AvEJAac/s9IZn4Pk1hMi4zg7
	 0gB8saNikjssMbvVonuQIELxay5SByLc+IvnaoJsT2TkTd123t38nIuzaqFPdPTOfI
	 vVQqfkevUvE2VuZY1Klzy1Nrki2ONAj3k9mi/94KZdBZ619QUROn5YdRMSj01yYltx
	 oac2g9OmwRXSZXBYFvugU0q+5uiomW35kik8Ej4wLiWTK407crim/fSX9ZJblIjiS+
	 GXYD5JQTMs2Pg==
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
Date: Thu,  3 Dec 2026 16:24:29 -0600
Message-ID: <179633666758.709212.1879412349721988470.b4-ty@b4>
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

[1/7] arm64: dts: qcom: glymur: add LPASS macros and RX/TX SoundWire
      commit: 3625c55003e924a4899cb8038a3be00e52008afb
[2/7] arm64: dts: qcom: glymur-crd: enable WCD9378 headset codec
      commit: a22a0b50b191648cc24d63706d480d2121da4af9
[3/7] arm64: dts: qcom: mahua-t14s: enable WCD9378 headset codec
      commit: 066500bcc1f9d3e68896841d396fc10d8952add0
[4/7] arm64: dts: qcom: glymur-crd: add DisplayPort audio DAI links
      commit: b30a5d44fec3989ed55b53dc863444fb3b0a444a
[5/7] arm64: dts: qcom: glymur-asus-zenbook-a16: enable WCD9378 headset codec
      commit: 53f4e92d1cd9553dda82cfa7a07760cb055ebc18
[6/7] arm64: dts: qcom: glymur-asus-zenbook-a16: add DisplayPort audio DAI links
      commit: a8e134dfba89f48d7db7716093e4373ec460ba4d

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
