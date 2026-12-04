Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427436;
	b=jodHW207AKmG7foYCZ/A7lpMe2GZELKgjmY01SG+1Fqnd5W5GMSI5dbcOGNLy27CM98p
	 8JkixLJiQbVYbwv183sawR5/Yfuw+172qWA+I4uQ91EgvdoYNjVZbg4ZQgQHc9L61a5UG
	 cHC2r6r8UB9os3FeBHwAkJx3gGTIZUDcZM9Rqe5Br7Eu0DT0DAJUD7AQvkWXrupErXHPo
	 SpgPIrURTPg/P7a8Kdvc6LeHDJFF89FwQ3WVPgQMT3CxXSVFpdkmXDigK8bY+a+/Z2DzT
	 C3En1D+8qtdbUfiwKAj2CjTKdkgs2/xejeBpiIeTUbs9gGR35jvQRGqd13NHWn8iG4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w0aqHKsrgEZEhTVS/TumJgFzpt2efxopMZdB5BY2oOg=;
	b=KMjW/WzqvVL878WKMvNndD5ZttgHXUtF8erVLrQXD327VV8LtK7NfnE4wBK2uOk+469Y
	 aptAqXRz2lhueoNyzZ8D2VeY/G4H0cPVxlc+q0bi7z3FnFrvxx8gS5BpRIKfCFajRuR1Q
	 7yN52HCKiVkXi0pJTSn5a5WExAGQhlilKlqNkWcE2IFw4SQoKyaAdpF3gEPHIqTHkQo1I
	 PNbtp8Fe/Uo8H1mU1tf5IM4UTRVxhgquypg3lias8K1OOhqI8ITvqPkCAKqHuGkQjl1u4
	 GD4HZxRy5lWKTeot4DIa4X0FHXRXv+culXW2PqnlAgpn7t+n6yEtsMw9inxXf8PU1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwwF9wtl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E980606B17D;
	Fri,  4 Dec 2026 23:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwwF9wtl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57991F00A06;
	Fri,  4 Dec 2026 23:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427436;
	bh=w0aqHKsrgEZEhTVS/TumJgFzpt2efxopMZdB5BY2oOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YwwF9wtlFEAdewyr40XBfQOcF8UspgHn41eKH9i3tfFcg1tOQzOdcgh8oDQJW8p52
	 ipxWlp12V1dIZzAzkYMgzzSRiX1kAQpTg5kUln50phKi894EXttJLUn0RhDQVp92WC
	 3zGt0snGIoxJ/KHyEVVSLj75o9a413Fk4InX0dPuLQAb6JjlMSwL7XJftnCJfr4ynU
	 fyCZpoyjVnJR0kz4A6b1iJlB1ilvYL6NCy10YJPcbt6OewIYOF5KonsL4FZWN88b+3
	 3wwZQ0usP0/TkHjrpVTLxG6o4Se4dOIV9tph2p/vPLjVeDNEP2ocwzFItxUAocVx51
	 3MJVDyNDScL5A==
From: Bjorn Andersson <andersson@kernel.org>
To: krzk@kernel.org,
	broonie@kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	konradybcio@kernel.org,
	Daniel Carter <yass27106@gmail.com>
Cc: robh@kernel.org,
	conor+dt@kernel.org,
	vkoul@kernel.org,
	tiwai@suse.com,
	perex@perex.cz,
	lgirdwood@gmail.com,
	pierre-louis.bossart@linux.dev,
	yung-chuan.liao@linux.intel.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v5 0/3] arm64: dts: qcom: add device tree for Asus Vivobook 16 X1607QA
Date: Fri,  4 Dec 2026 17:36:33 -0600
Message-ID: <179642739270.1649732.7780681479267427571.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <45f11591823b4395aa19dd3a3ee6dc90@gmail.com>
References: <45f11591823b4395aa19dd3a3ee6dc90@gmail.com>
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


On Mon, 16 Nov 2026 12:55:27 -0800, Daniel Carter wrote:
> v5 of the series, collecting the tags received on v4 and adding the
> Cc: stable that Srini requested:
> 
> Changes since v4:
> 
> - dt-bindings patch 1/3: collected Krzysztof's Acked-by.
> - soundwire patch 3/3: added Cc: stable@vger.kernel.org (as requested
>   for stable backporting given the Fixes: tags) and collected Srini's
>   Reviewed-by. No code changes in this patch.
> - patch 2/3 is unchanged.
> - The series is rebased onto v7.4-rc2. Patch 3/3 is functionally
>   identical to v4 (verified hunk-for-hunk); only its diff context
>   shifted, from the treewide devm_kmalloc_obj conversion that landed
>   in v7.4-rc2 for drivers/soundwire/qcom.c.
> 
> [...]

Applied, thanks!

[2/3] arm64: dts: qcom: add device tree for Asus Vivobook 16 X1607QA
      commit: 3a1ea73d8527fc074d73582b7b7eadc1b0db9709

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
