Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790096;
	b=qY1+Lv7WKDwHEq7G81y+FOAnReomSzKwBnWVJR8/4uhNYudviGdtT6W+aC0pS4FWoPmg
	 Nwe9XX0VMqwKa1kBq+ggnbXrqrMhdTeHMs3SVIyGziOHvu8L3gpRkJUDSSwojohSrPpZ3
	 wCLnVAz8E+gPW4RGu+iOnw9mmQEUAussOoMK8rLvlvgAd8Js/Cenf3PpXJ6SBiCojbUFq
	 rvRW0wkMRXXn3tqPV8X435YadYVbt007rErLESR7KL39lPF1ntY0KBRshgAxZM5b/IZ5U
	 Lskngl6wPNSrSVv47Nb4wZtmkyCvAOhykmfdJqQf7KhM6Q/KNx2of4O9pV7f1PPGEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zoSTscyaNQJxdVp1YN/Ue0+EQt5467ED2WUAC4MDngw=;
	b=MMxFH7epPzafLWVD4l2b4abaIKc2MhIo/NuBpf8+jPIDtv7ugtPaO952nYlEWgtSjEyx
	 MVEhIopF+AJfhgQfB8TjqpJpnuVadw2nGh2nWI7G/TMsBplLK0gPCL4BCtsQ+EjJXd54U
	 JbNE9ECbBd6aR9+1deAdEM0S+pmeT/AhKP6FiB/41me0AT6Drb3G8BJhhTXWox8PcRjMC
	 2H1MnUSYI7LS6MB2rSwyT4YK4/dLANr0Wqu6tIiTtpsAHDjNamYQqng5iP6/3DlMnROCa
	 d1Hhoe4gRYCGgYcaqVUkFS96L4UKbD+Q8/gN9pfohVx6jP9f9tWeMCxCFsaPi3gtmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEqCxGuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E59606A31D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 04:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEqCxGuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81D91F0092B;
	Wed,  9 Dec 2026 04:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796790095;
	bh=zoSTscyaNQJxdVp1YN/Ue0+EQt5467ED2WUAC4MDngw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YEqCxGuZ0ir2Cw7fAIurYKYKWeLiZw9Tk4ezQaQfmNvVR6XJfdHdONnAZVg1QJDea
	 7vJLxnDz2uv3WO4LfuRJW2xt1dhiG5RjzetnyXxtFPXxTfDgoLkTY8UB52LwyvayH3
	 Cy6Maq7wisdrwmgWqJM59OGN0h7Za4CQ1cqDl9CPvFPPovnWpkPgKaS+j5u+ydnYAV
	 JYbiqfcNcGpsf2wSscMUNtAbfemDXeRgVNHLOYEFWcs+5VrwVRl7x+w80+aIpO4/Os
	 RAycrLM3yodcxpGJbDMufCQEKMIFgN4YHWL2TgVUMIBp3Ry5Kd1N3XTApzzx/hMt/B
	 3DEsczeofPJLg==
Message-ID: <sashiko-outbox-258034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: SOF: keep the topology module parameter on DT
 platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bard Liao" <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261209041225.3801811-1-yung-chuan.liao@linux.intel.com>
References: <20261209041225.3801811-1-yung-chuan.liao@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 04:21:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: SOF: Fixes trailer cites 6c393ebbd74a instead of
  9cb86a9cf125
--

commit 52a3375c3114ca83837615538b7df3e96d72de38
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

> ASoC: SOF: keep the topology module parameter on DT platforms
>
> A topology name given with the tplg_filename module parameter is saved
> in sof_pdata->tplg_filename before the machine is selected. On DT
> platforms sof_of_machine_select() then overwrites it unconditionally
> with the machine table entry, so the parameter is ignored.
>
> With an IPC type override this also breaks the IPC selection: the file
> check looks for the machine's default topology in the IPC4 topology
> directory, does not find it and falls back to IPC3, e.g. on i.MX8MP:
>
>   sof-audio-of-imx8 3b6e8000.dsp: Using fallback IPC type 0 (requested ty=
pe was 1)
>
> Only take the machine's topology name when none was given, as the HDA
> machine selection already does.
>
> Fixes: 6c393ebbd74a ("ASoC: SOF: core: Implement IPC version fallback if =
firmware files are missing")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
> Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>

[Severity: Low]
Should the Fixes: tag cite 9cb86a9cf125 ("ASoC: SOF: sof-of-dev: add
parameter to override tplg/fw_filename") instead of 6c393ebbd74a ("ASoC:
SOF: core: Implement IPC version fallback if firmware files are missing")?

DT platforms did not have a tplg_filename module parameter until that later
commit, so sof_pdata->tplg_filename was always NULL in
sof_of_machine_select() before it.  Citing the earlier commit can trigger
unnecessary stable backports to kernels without the DT parameter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209041225.3801=
811-1-yung-chuan.liao@linux.intel.com?part=3D1
