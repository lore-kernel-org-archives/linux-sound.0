Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662262;
	b=GLT845ofsXLVSbCOjz5Rt5HUv4W2i1mAcBCNAI7pxTaFIr52HmdSR5rdaABWk+xx5y/3
	 os+6YNq2UYgTducgn1isRCzJp8KCqAvhO3ahwWZtbWwAOnSY37cCpGTU6rl0ZNNn4qo7z
	 grZUO46oxPW9/Pwg1hFt5jHXcGevNE3LZZKPZHqayxO+5JC8rZgIyHGryW46TbpuGKfRh
	 +2rm/Uy49Z322xhynOWbH73F+na5KREydwc3uLNDSBRxyaa4UAKIWusDGuL1EtuWW/jSe
	 7eFoqO3/4vSwXLKu/64TXCAAlo+D8+atp+TWqcNEFlBu0VdcP1fV5duTU+N9Jf35R1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Iyz4BybIISGGrGeCMekCyH22Stb4t1Owt39C7OGEmEQ=;
	b=IAJPoGRwr1vWojT03I4YUuNVpl7+aZ808BCrGftagT4u8wV4hmka3piobvUzLQYuOXLs
	 O9sipVyDtPs9jrHdtm0FcUMO+EZ11UvmET46yfsmfrIkW+WQRr6psb9Zx9UutxzXKmJUm
	 NockO5di1YsljNOfEPX1PY8K+jST3s0nXmea56m8zRyItvTfeKV//FonZszYjcNI0DKDi
	 q4RhqRs+3Ydf/FKMD4gGMP9P246gTu6QAYTQL539GmXCBfwQwBWAjV7vEMRTSpyfs46c7
	 A3J8+QyCZ5pju+dCiIs+10sQ8GCjOP13/uLzOKMlTaD3Y8RecuEwwz8oCRUhWS0rxOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJgseK7Y;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B25606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJgseK7Y
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so123453e87.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 08:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662260; x=1797267060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iyz4BybIISGGrGeCMekCyH22Stb4t1Owt39C7OGEmEQ=;
        b=dJgseK7YPtUcI4GHTRlr9HWG1xiD8oogdnQf5tFp0YpgEeQ3nhYVyLM4wVzA95adK8
         bLFVmpnZt2I3Imeg5Y2LBV5XhMuFb3iwS6xkk4G5wUkPcxpUKsS2m+CE0a7H2mSIje3O
         6U1IqfMGKBYvc0mevNIQILjL42UCUop0ndht//jij23yRsCW7Jg+hm0IzPmSEvi3co2/
         vdZIqgsm48ydyf4jAmjr1WyoULq2OWO3CGdPW6sf0fr57wrC6yIdagrvMqNFlwYqnXYe
         KH3ZeJ4I1FiyvfRBsja/x5Za//9rzPf+XAFfNPeK4yLyw+zCIlp5GtU8RFJYCKKCTHJH
         qNKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662260; x=1797267060;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iyz4BybIISGGrGeCMekCyH22Stb4t1Owt39C7OGEmEQ=;
        b=dBQV982x7zEt/QE71GUWFu/W4DgmMQD+++bJU+g6meFfpMUH45UTZtqhujwTRcybtF
         DnScx8YRdxDbcGanZHIb7lve7VToitzfZSDM4NEErO0vq+3ZTdC3pg6tc0SXs3KZUP9J
         +PA9GulU4dum6X37M5rUrqia2Nhj0I0RmjWhsFUON4Ai6IfbNZeebAQo2PGWaZVzGO5R
         WtyYy4/vw88MlipzqShrIJNKWV0ylQ8atAoxRYavJqNI8RIf1i8xVNtxh+k/EHGIrxIF
         88sv9XNL1jH2w+CCyFiy70Cr49scnmx2bnV0l/XU4W6FEg3odnEsWao4r5h5cQrt6zSp
         GCeg==
X-Forwarded-Encrypted: i=1; AL+hErH6Y7loE31W6DuLS3sql+DUlsl8rPmNdJbpXU8nEUL3gNQvijVhG74+UTVIFMgsdhKEwHDy8XdrKn5mBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdjMTLwOrpLDUuXourXnnKqR9Ldzb81dRJ4GuEueSt43ls4uy8
	UmlVSl0+6GpoYF0l3MuFrW+m2DbGHJhSKDwiYFDxd78HtwOrlmFaQvLO
X-Gm-Gg: AZFdTZeBRu7vTk1EJiaTT+5T/6I6TkJsj1JHbaDfdGAyPk8PeA94f9x9hT6l5S95HzN
	ePiahPlDNRM4+evan13PRZZ1k7MZqlRw8d9Ay3soWn22RkTQRA3rHR6yKjBsBEfwCEcqsusMDTa
	gZR0nPl66qkND40G1ts1zZCyE95sbVv/FzUYyfhWijp9y5iqd7R9I6gMWFgXzE4ZF54vZkxhbE8
	pXEUbR56srrGqIej5WrAJIRK19vQ9kq436RSWaIyce+XIcUcsBHcoAxO3NPCLvLCALpxoR+ohrE
	FSJTMZ8niQ5cEbJSatU02o9TOUmfTqhSnHDw7I4NsO5IT1ylBv4LzoBb80mkrqTlm17lD/2EemD
	wPTc74SElSCR1HMFn+zbWr+y//YRG4QW2WtLqEW60UPEYI5RxZDnfhVEcxRz1RRU4JkBAWoPEv6
	9XhbPd4PtMdMvov1XvGl4yMsy1HdtJjBDFJjUCIe/8yfrNvGmBp4y8rFeJmuAEsVpyIVLgkx4Rl
	KS8cZKCUR2ZfisJxNk5go9kkUXGOhRtJpAc4w5cChK4AJl0uRKtXM2vATgq4R0KP2yPVJey35yW
	69HF5Bf/ChuDnw+UaA==
X-Received: by 2002:a05:6512:4017:b0:5c3:a4ef:df25 with SMTP id 2adb3069b0e04-5c3a4efe30cmr582756e87.32.1796662259720;
        Mon, 07 Dec 2026 08:50:59 -0800 (PST)
Received: from glass ([81.25.57.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa9cc3sm3034081e87.78.2026.12.07.08.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:50:58 -0800 (PST)
From: Andrey Starostin <ndrstrstn@gmail.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Starostin <ndrstrstn@gmail.com>
Subject: [PATCH RESEND] ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23
Date: Mon,  7 Dec 2026 19:50:42 +0300
Message-ID: <20261207165042.19853-1-ndrstrstn@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Acer Extensa 215-23 has an internal digital microphone connected to
the AMD ACP6x audio coprocessor, but its BIOS does not expose the DMIC
through ACPI (_WOV / AcpDmicConnected). acp6x_probe() therefore falls
back to the DMI quirk table, finds no match and returns -ENODEV, so no
DMIC sound card is created and the internal microphone is unusable.

Add a DMI entry for this model.

Assisted-by: LLM
Signed-off-by: Andrey Starostin <ndrstrstn@gmail.com>
---
This was applied to broonie/sound.git for-7.3 on 2026-09-15 as commit
581289734a6d ("ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23"),
but it is not in the current for-7.3 history, linux-next or mainline,
so it seems to have been dropped when the branch was rebuilt. I'm not
aware of any report against it. Resending unchanged, rebased on current
mainline.

Link: https://patch.msgid.link/20260914131610.46732-1-ndrstrstn@gmail.com

Tested on the affected machine, running 7.2.3 and 7.3.6 with this change
built as an out-of-tree module. Before: writing to the driver's "bind"
attribute for acp_yc_mach.0 fails with -ENODEV and no DMIC card exists.
After: "acp_yc_mach acp_yc_mach.0: Enabling ACP DMIC support via DMI", a
card "acp6x" with "DMIC capture dmic-hifi-0" appears, and
arecord/PipeWire capture live audio from the internal microphone.
Speaker output via the HDA codec is unaffected.

DMI strings of the machine:
  sys_vendor:      Acer
  product_name:    Extensa 215-23
  product_version: V1.18
  board_vendor:    MDC
  board_name:      HerbagEX_MDU
  bios_version:    V1.18 (06/18/2024)

Per Documentation/process/generated-content.rst: the diagnosis (HDA pin
defaults, acp6x_probe() failure path) and this patch were produced with
the help of an AI coding assistant (Claude); the change was reviewed and
tested by me on the hardware.

 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 505d481173ce..8a602726a13c 100644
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
+			DMI_MATCH(DMI_PRODUCT_NAME, "Extensa 215-23"),
+		}
+	},
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
-- 
2.56.1

