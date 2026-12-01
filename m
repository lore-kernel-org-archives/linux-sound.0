Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119632;
	b=j60yNHuoqmrh9f6j5T4ae8P6L7xXACuaJe4KZ0PaZ3uA9bhywTTagU1sfLdqKrK2366p
	 1e2eBpM7FzsLWUuES1KE/9qzr7ofKdr8hY9Sy3PQGtt7JAZ7/TgZ4YctBZFF61Jda828b
	 PtMbFnc+G76AjDZbFu/jz9BYeWj7Q6diHIgauprmeE3VSCOrgODpNUvF3D1DfTBWEX0nb
	 wE/0ufGNCtIwEJ8NYAmQ6Rx829D7mdO3drbphXoPdA20zISgjvPvcbWGkEHhrM8YZkLvt
	 2nMAVMff5rMVXBt/OXoyifpBzeEfM8BbnQ5vwmYsM7rp2DAh5Jp6vCV0791vdlMAPkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ImGkOp1wyTfuxOmtbtzIFq8Y6Mpxo+y3dUoB5hiNpdg=;
	b=l1SK7hvU4OIHnzJ45NBCKHf5DN6RAtEuZUqQVWsFgpbpJZ614NqNew5q6mA1f/p9Ch+Q
	 vZTKGwyTzPLHe3funzV9UabVilYUdPN5n6+Zjt9Cvwh93h8gn8Ld5qBkcJSNeprpxbh0q
	 aSVFSw5QznN30+SXIuDs+rW61iNIowwLOMway/NuzP35WWDSzg4uc1uY/I/96YbhSlvq2
	 LAFAYSumzDezZKR/mebVEk2+FTzonEsMLI8lxn9fP4D9xlmFabmvqI3g5Z8iQLfdAZaLk
	 Ba7oWKl/Xl2BUZxcTzuwNZQchnQCC991TGTrjcOnUOFgZWmjS78rCHuJQhuXTV9bj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uyy1iUsh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvyfGgLe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F48A606A336
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 10:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F48A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uyy1iUsh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvyfGgLe
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nTUU1232504
	for <linux-sound@vger.kernel.org>; Tue, 1 Dec 2026 10:07:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ImGkOp1wyTfuxOmtbtzIFq8Y6Mpxo+y3dUo
	B5hiNpdg=; b=Uyy1iUshJkQDd+AItXhZlK+cdpcU9ZlgWY2mu+1m9bUrkYgzHBe
	qFkJ2Ch4cqMZWaJKobXa1n4wB6iHs7k1XGWxDA3ZaUDwYwLOVWY8hHYaHb3JckOM
	E+5nkGRx7W3SdiUHhfsmxkBVYtxvd4njamNNIXiEV+vKHuxTYOkvyewYd5mDoqwp
	/IpDlxWMcaf8z5u/Z77Jd0kktVRY7R8h/Y8P7aXmKGpPN5kkuachKRsKIyRAFtKe
	Mr7SjqR/NWupzeDDgk9mFHLrDVGIIvEPD3SWeoH6grffb02dv0MrTqQQkUu7YNi2
	7w3isB+3hXAeFbxisWVVweoi0kSRYchm+gQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgu86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 10:07:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94961ed97d6so1903969185a.1
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 02:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119629; x=1796724429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ImGkOp1wyTfuxOmtbtzIFq8Y6Mpxo+y3dUoB5hiNpdg=;
        b=CvyfGgLebY90JtmhYcg4jwlzXr1Q426UUXwBUAwc11KFJPMpn5LP6X0DVeTKywJlmq
         FKj+OnZ7pz79FKcyq5Od5kIVL9eRJAwClk/dxUj8pV88Ga34D6OY+E36wxHswe3k6DhA
         oZqY7H/iGI9r7lOtf0XsuquPY6qXK6nZFPIAwRrWIpy3+n3KvQ8knWoLQvicJ3AMPjMw
         fJx/OAj2IKaJKga0fkUuSlEpBSdOfFr75ttq+uXfXNAYX2kjhr2Neubilao5enx+iSoL
         rm6rSJyyJWhLVMpOSDO4hpmE/X1Gra+ANdVSG0Yd/Nvw0Blz6uWWr6NeZpfU86lcy117
         Ev6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119629; x=1796724429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImGkOp1wyTfuxOmtbtzIFq8Y6Mpxo+y3dUoB5hiNpdg=;
        b=tIOekplvhRSMgqRF/7hgnuLbCvhDAJ9aQHSC1wLPiB2ouVNquhKaMZdKZRztdHHKua
         IoNmrTVnNzT3w/SuUO3+JjjJ+x1VWYxC4ZcZrAQkqOaotQextlqJxjBDVel06XZKwJrE
         0nNETibpqvlt/x3jafafXSzPNf9up6npGYUKYmEI4MkTbU962EwVf1N3parNBMhnOlov
         CUo4Jm3qRfB87ah7i3+6sgFAs1rvHsJE5vaJhBkCH+vYNubJraQ7dwrj25Zr/xQQ83q1
         8+abTE76Oc0ZT9+2AHQdF5UnJrWPAm9v0fSodqpaPqvGMP+pYLbOB5Ajgvwo++Zq+JBu
         KsCA==
X-Forwarded-Encrypted: i=1; AL+hErEGNKYswzPdT6m50thKaiC3Ze3MWIHZ8HlrwmNIvObjK6SiCGyaZ/L+oidW8BEITkFjkioBgBDpS0GXIw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8E6PkpZQiQSSmu2vXJFX10pvpgSFHBFVp05I9sfBsXtmISBpR+
	AXGJHbxLpoh9lg5eMo5AJFj0v5q0WVSVMR9KcVEN4fTL9X8dtAGqmL8BhvuUgNoHhCCx2ILEG61
	oBQy4GObMG+euJP2dAdwLjhLp51QLTYUabi77xxbqzYAgvmC7dTmmYn92m73fbd9DXg==
X-Gm-Gg: AZFdTZe2eapsTr+VT3PoFv/FINHcf6pOU3YK/uh1Dedy8FrmpRbxqpa2dMV1kYFUe89
	x+e5Gw9BkuOXdLrgU42M+zOFtCIQxLLACorpjKQqRC3p87XGOnF/TsFU1Zs2siGt3fpQFh1W7Zt
	h7hxBr1Dpf8Gzp6NeYfA9WeYmAvPeRB7qqj1FfmTOINx2mDQTPgk/dErn+v03QGy/62WsdzLPQ8
	N8/iIsiqItuZ7CFjxT/EPLKWpAYw5033AyF/jIHr3bPMA4zk2E2UXAtX1bPAyxdDvbhFkU6gfkx
	+l5XiZQXvw23Q1PJpS4MlhUnaVpHMnAHTK4o9PgbFBdCHAifx1Yy/GGo/gnd4K9dzvQ/02kUNbW
	Kx5NvCrqvKn70tVLjBvxRxllLvPT/cm9hwWX2TutaxAUKRS3fAeA+FaF15ga3q2ze
X-Received: by 2002:a05:620a:6401:b0:93f:2571:c317 with SMTP id af79cd13be357-949b36030b2mr6416843585a.28.1796119629156;
        Tue, 01 Dec 2026 02:07:09 -0800 (PST)
X-Received: by 2002:a05:620a:6401:b0:93f:2571:c317 with SMTP id af79cd13be357-949b36030b2mr6416840485a.28.1796119628728;
        Tue, 01 Dec 2026 02:07:08 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1014901705e9.8.2026.12.01.02.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:07:08 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: broonie@kernel.org
Cc: ckeepax@opensource.cirrus.com, mstrozek@opensource.cirrus.com,
        yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
        lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2] ASoC: SDCA: don't narrow DAI channels by port mask on DPCM BE links
Date: Tue,  1 Dec 2026 10:06:33 +0000
Message-ID: <20261201100633.26684-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-GUID: xsT4nNRGG1uqD6GVYp7khu40Uy3JgwVR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXxml0SKO5fEsh
 HswRTd5wmbDCcs4oKfRJ6JwfaOmdsm3+u/1GyL2wRGDcKv5fd78aombfVq+t8z+SFR/udEFFAmp
 iNisyAiTIShpqO9IWZQ7V/uXWDTKKpfgojtG/crSXRYANhnhh9M5W9EBtkta7OZJLa9KrXAeWzz
 sEnJfMGR6GAle1gj6zkupWbFcT/0/LuUMfRS4HLXWgmIY+VwDtK19lpNrE/eW5d3hbMXc+1xjHL
 Sy/Y/51DGvy8/Xsm0b2qpWqyJ+kwAQycAG8L2JYVhsmUONsbAm1kVTaYlGFpniZ6SforZuQ5Viu
 K3ky1M9NFp/tkKyYSQZy506ctsoW0QYheubdqfkmRWO/aQLqZlhtI2UdjD8DYngqH79O2Kxr1zF
 4Ct9oyHDX7Z6LCkVoY5eXki78bmeIlttOB1Gw3CjSmfQuQIF+Wh2AqyjaYwEs2G+cPVEuXMiVLG
 uYB1LgFdiEHrQk6OFgg==
X-Proofpoint-ORIG-GUID: xsT4nNRGG1uqD6GVYp7khu40Uy3JgwVR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX6dfDqbJp3hww
 OrV60SVNx3s5PwGsCGYnD4DdFpNBIy+MLwSaUAiDYZ8W+w5y7wzOTE9FEaCUVNPwCdSfqapDX9p
 TM6AM0wNmzXDu0XeTnB7t6n6ZkFJC+g=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9c4f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=JbQxR-g00cxq26BlPqcA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

Commit 8bb24d87078f ("ASoC: SDCA: Add port constraints into
sdca_asoc_set_constraints()") started intersecting the DAI channel
mask with the SoundWire DP port min_ch/max_ch for both Input and
Output Terminals, installed via snd_pcm_hw_constraint_list() from
startup().

In DPCM dpcm_be_dai_startup() aliases be_substream->runtime to
fe_substream->runtime, so the per-substream rule lands on the FE
and narrows its hw_refine().

For Output Terminals the port sits below the DSP capture graph,
which can present an FE PCM with a channel count different from
the wire. WCD9378's headset mic is single-channel on DP2 but is
exposed as a stereo FE capture by Qualcomm LPASS; port_ch_mask is
0x1 and any arecord with channels_min > 1 fails with "Slave PCM
not usable".

Only intersect with port_ch_mask for Input Terminals and leave
Output Terminals on the cluster mask, restoring the behaviour
there to what it was before 8bb24d87078f.

Fixes: 8bb24d87078f ("ASoC: SDCA: Add port constraints into sdca_asoc_set_constraints()")
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
Changes since v1:
	added fixme comment as requested by Charles.

 sound/soc/sdca/sdca_asoc.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index d58be660ced7..bf447d0f34a1 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -1625,7 +1625,17 @@ int sdca_asoc_set_constraints(struct device *dev, struct sdw_slave *sdw,
 
 	constraints->channels.count = ARRAY_SIZE(channel_list);
 	constraints->channels.list = channel_list;
-	constraints->channels.mask = cluster_ch_mask & port_ch_mask;
+	/*
+	 * FIXME: OT paths may re-channelize downstream of the port (e.g. a
+	 * DSP between the port and the FE PCM), so only narrow with
+	 * port_ch_mask for Input Terminals. The proper fix is in DPCM,
+	 * which aliases be_substream->runtime to fe_substream->runtime and
+	 * lands this per-substream rule on the FE's hw_refine().
+	 */
+	if (entity->type == SDCA_ENTITY_TYPE_IT)
+		constraints->channels.mask = cluster_ch_mask & port_ch_mask;
+	else
+		constraints->channels.mask = cluster_ch_mask;
 
 	if (!constraints->channels.mask || !constraints->width) {
 		dev_err(dev, "%s: no valid constraint masks channel: %#x,%#x width: %#llx\n",
-- 
2.53.0

