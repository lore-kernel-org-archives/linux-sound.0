Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.85.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291820;
	b=MaQ/GUdOQZHjM4FPtM88YrOPOgPlPYVCvuDMBdrlIokcJVgaWYQBvrCoM3ZkqGz9uxHU
	 BnFTwL0yL68GwB3rSzN82NtC647RS0x1Lsnp9KRL561DhHMP+5Kn6MxJWPIPV+cLfiYWH
	 pmi2FadHJCEaiaIH1TfVXLaXSwF6lDTL8xrabi3VqoCavRamh0WRsQkMOb1VFcib2VL11
	 ww/IUof6kN7Zy26YATHagKSQ+uBccxu8CG2d6ORZajyqasl85gqQ+Ck0m626Z45qjhU68
	 IJ/PssrPIpfQNCarR0Ktnpap+hdVjIwwDFrG2LN+onep3FPdAUXEdf69LAeGnpVcU4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291820;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-JNJ:
	 X-Apple-Category-Label;
	bh=2vC2OcLoTGInKd7Dj4F39QiAY3G1EweQM1S6HRSALkU=;
	b=Zs6JDDS9IiTiDI93jnsvuPcUJ3DnbL1WWkjcrB9h9BDh/w2seaC9ekEnefgAy4eHncQ8
	 prJe7PxNHiB8r1CsQxahSxm5IKrUwKdV5T42a6HnQSuKJ0J9/jGkI9uG+u9UctnLDPkh4
	 PoUm486EN6jwiEBDng4X6U0C9Mxu7bjtf/6srZouOCWTT1iJvICv7OCQnP25qiOm3KrWK
	 uRPvEEphhg4rjJOmk21KujiCZLafujpvKiGmYuvaSu5v2MHtLM6kLwEGitbBbLO8pX5d7
	 tHSKRH/OIM2+qrC/zTMeJo4Ln37xbiEDYDX5ZJQwOijxOYWhLAsBwPZMDqi74uragpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=me.com;
	spf=pass smtp.mailfrom=me.com;
	dkim=pass header.d=me.com header.i=@me.com header.a=rsa-sha256 header.s=1a1hai header.b="zn/FK8pv";
	arc=none smtp.remote-ip=57.103.85.171
Received: from outbound.qs.icloud.com (qs-2006d-snip4-11.eps.apple.com [57.103.85.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D210606A32F
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 23:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D210606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=me.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=me.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=me.com header.i=@me.com header.a=rsa-sha256 header.s=1a1hai header.b=zn/FK8pv
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-4 (Postfix) with ESMTPS id 7A9D63000092;
	Mon, 14 Dec 2026 23:43:35 +0000 (UTC)
X-ICL-RepId: 01a276f0-b1d2-7889-926e-7b2f4e45aaec
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=1a1hai; t=1797291818; x=1828827818; bh=2vC2OcLoTGInKd7Dj4F39QiAY3G1EweQM1S6HRSALkU=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=zn/FK8pvUa9w2usrQ0OMiFUMpDcDJr5QmMBougVEJYfsg3qvvE1NLqQOOd8g7WvHKnS2hRuuu9PNj9jnZweA3OzcQlTNC+3aFimkDNYez8PrrSn35owapF+r480OB0lav6QKbZHLWdPbQj3o1tT4UkyTmXDCBNLOEVz20vLfst9slEz6N+stdfNRSR5Pqsv/kA9hr6qUEOS7r4EhYzH38Pi2F73fv0GQD2O7/aGNT/VqWKrW3R+clKMzmXfwKdBiThC2Q/4+7vXN9nDQK2/jQuTVExupE8ygvywp1GweJAqqTCWWcqLYfWbKUhIzV9NUvnnJE6xXV8xtcMqcRy6ybQ==
Received: from FSOCIETY.tail2c4368.ts.net (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-4 (Postfix) with ESMTPSA id 732A730001CD;
	Mon, 14 Dec 2026 23:43:33 +0000 (UTC)
From: Clark Wallace <clark.wallace@me.com>
To: broonie@kernel.org,
	Vijendar.Mukunda@amd.com
Cc: lgirdwood@gmail.com,
	venkataprasad.potturu@amd.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	Clark Wallace <clark.wallace@me.com>
Subject: [PATCH] ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P
Date: Mon, 14 Dec 2026 23:43:18 +0000
Message-ID: <20261214234318.9483-1-clark.wallace@me.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: sDUHl2CTcuKteqdVham78YbtNz_CXg5p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5NCBTYWx0ZWRfX4KCVdTNjldWo
 eK7vCbKdpwf++HzjSNMum3OPaFd5/PG0/t1HnnXhYL8n9qfRGzm28qu9x9W3Chb1Q2mjwFFn582
 yaqBS6KPhD84ZgYkVyF3LqZj2Uer1H0/bYdgxSffntj41Zvu65j2TOLLa1nXfiRRklYLIP/mBDN
 LXGA4OaWoOPegob3y2oq0s6FElmpnaXy1q2WBUrfT6+8ovYQVgW6aiodx0JD8KCaIMEdJS8fSxG
 nTsMsls1lG3MDqJG3Oi054AY2QUVXmSwtyGSB2BVRMhYRQ1tbnGW4D67qeRZbrYHfpq6mnARkVP
 CuoU5GwBefSoSuEOEkIAGUXU6L7V+ANeY2hvJTpGKYR8bhyTFvxAHGTxhyAdp4=
X-Proofpoint-ORIG-GUID: sDUHl2CTcuKteqdVham78YbtNz_CXg5p
X-Authority-Info-Out: v=2.4 cv=S4lMU4sP c=1 sm=1 tr=0 ts=6b207f28
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=kwSXT1ola7UA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=M9Sav1zvfn_GK7Wt-FcF:22 a=HHGDD-5mAAAA:8 a=SOhAH4o6LatZtiZNRvMA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5NCBTYWx0ZWRfX20IpnXc5oiKe
 Q2kKihqXUZwcp/N4/foERuOLDujXV9lY09rSerZlQUow3jt8oOYEmwCJVZMd53k6+wGZcDcd2jx
 iH3EUaIFrjQgaKc2NUbHt1howiKt1PE=
X-JNJ: AAAAAAABtJIf41hJVUUHtm7884MutPm4q4izGWqZugVmcbmXMo7nCNDDFJb1qy1HE8Kkfi
 G8NzqThPdfyfNUOGG3OunhdHiBoxb3o5sDy1Sn/iWwFCqtCbzN0/22pwZC3ZtY+UAFGu+J
 WbqQNqvo9gypW5YijaT4++at4jiJIk2xGwcn2KO+FKbcAMAD8d0HcyBnCGuL19ynDTkE95
 VkgTIqs9MkCS77fyacype4NDLmDmOpwt17zzSr/mRIx+sZMQv+znSdieOKKNjgs/zkmVgI
 mFz6rLSLVoA11/8W3x93Etz99aKy6Q3QqYkTpz8UVxpTrNyi3+LeQdVWUqLuJSpqGR95sK
 54nkRPoOCpgCioeIEvGUzgN3Tsyfi0orzP9nucDgU98wICAEmyEoKVb4cwbJzErNa5I97m
 MtaxPF3+b5fXGbiMkTXFzqIPT7sSmxz8AX85UqzBdFOBmeR+AueqifxWCE2iX8uTOYqqdk
 hu4tl/9BiEh1NFj5k/MgmBBRGrE98LFxEAqtzzfTZvTi8xMGEOoIYTjJFFswJbxmEi5+Za
 v0uvrFnpE0voo/3fkboOls2kHKo6Mne6Lw8pGBRGcPImKK/08Es3dvP1wXPod97A+/MVwJ
 8km3Txscb0vP1C0Qve7XibNvNvf3MR7ro2X1I8E1k64E77EdnFCg+cBMUTmdHIzcomdSEm
 a6kjKfzGiVCRPyNfJAgPOfcDiiRLZYKsiUJPIh2d8J9gwG67/bWpBC2dbDC68Ll0m7dYFi
 YTXdDTY1i1G/k2hG51cBh7TmI6vSGxejOwC43qVtVJy7RzvSA6FsXYy9gwFUBrjp6X1w4D
 2qPdj7CxyttSaG1eNVCfIStWNCYLPSyBUhRi00UkIyC6UV7XUytXQZNBsP9YKNHTkPc5ir
 GRcUoGndf8x19xtASJyxWboR1/bfzOEsjYR/PWsHMtzlE4jGY2QpHABrP0GElCndG0RyeL
 djyvoeNZZLCrxogROkeEKmHV4BRMWpX86KB2RjtcmiZxyKI029Za6TO906cdP181PsCyMM
 zo3/okSQmyv5OGQRPmWlo2eb3uy1fdAWjJvDA+mh2wWclAETyjPbbGUoFSCykgPUKDLSrX
 VmsyGeUwAcoaGi5hv0myW9NcyHdFXJiV2uQ4U7CrGJndkPscATUEvI4nkssEMom0JmwOOX
 3YrIw11en0HXnRd+eV9KWaYfh+7MvXRhRiydRi9iF4HgGsss4z0zhenBj/zakz5x5mgn/k
 Go5GyatviQBUxZlOurJrOYDt9mAQWI8im1AVzexYsiL2TLqvWGpJdTuCbkair5g=
X-Apple-Category-Label: MTAyMjA2NTczNDokY2F0ZWdvcnkkX1BlcnNvbmFsLA==

The Acer Aspire Go 14 AG14-21P has its internal microphone connected to
the ACP as a digital microphone, but the BIOS does not advertise it via
the AcpDmicConnected ACPI property, so the acp6x machine driver does not
register a card and the internal microphone is missing.

Add a DMI quirk for it, like the existing entry for the Aspire AG14-22P.

Tested on an AG14-21P (board Dove_MDU, BIOS V1.04) with the v7.3.4
driver plus this entry: the acp6x card registers and the internal
microphone records speech on both channels.

The quirk entry and this changelog were prepared with an AI coding
assistant (Claude). I reviewed the change and tested it on the hardware.

Signed-off-by: Clark Wallace <clark.wallace@me.com>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 8a60272..13703f6 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -52,6 +52,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire AG14-22P"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire AG14-21P"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.47.3

