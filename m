Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305694;
	b=uEWASxy+rx/2rjFDGH1B9Nzd7HAD9wysff9/TSh0ewwpYv/pbQOjydbEPx1iZ//OwH8g
	 BhF0Q0a2loCQ3Jbouxyjr2GuoH2jW0PW9u0mmWyS5QDHY8Fr5c7u3hjxvwdHRDA4hURpN
	 BfW1gRjUOgDkWwd1EIyGyc8lKEbrFQomqpSupA8c3AZrQa1BsXLnXTO9bnSbE7IfyUe1K
	 UH8uVvJaY+orxNcqXTOSyBslw7+EOzYZ8FolPxQyxqD8GBLQBxteYNNL4s7RuHQHhnmpH
	 njq3/0dCOW15NJxylPGxJGTWtpKcmgHRfMPAT58Z/qC+g+pYYX2jWLuG4JIFEDurwqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305694;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=leYbV5o1ElDFCGQFnzT3yyXHQP0ZPRa/lQ/OltpRJKk=;
	b=ekTsUGSar72RX+pXxVBdTH4Mo/1iZFWfOaKFAbV8f330J5OZfIFL5TCLqknlYHpB0Umn
	 m8wsThrISpwJrKeITqdEnJad3Y1S15T+tNuUEaTbuT9wwB5Kk52gicqR8W+wEM8BE2CYy
	 9GTUt3Zp66pMfkinlqxRMP9P610mjiPa1XyO54gG8+4gN6L3DPAjBpKR2TtHM0C390/j3
	 1FvRWKCEXo6zeIEOemXOufK0Q5wcPGe70550lQpX/iJc3yWfMDholVc1o3bw7RMueSmVP
	 rjHV/hCoc5so8pSEiWPJTcvoHB+yYM2bAB/ENQXiZYw+EOtNuriI7h+oU/ZMo0je2cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZU6eOUL0;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="JJnP/ELC";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZU6eOUL0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="JJnP/ELC";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E235606A32F
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 13:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E235606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZU6eOUL0;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JJnP/ELC;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ZU6eOUL0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=JJnP/ELC
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 8136C5CE30;
	Thu,  3 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796305677; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=leYbV5o1ElDFCGQFnzT3yyXHQP0ZPRa/lQ/OltpRJKk=;
	b=ZU6eOUL0EoVHWHtaXWwQlc6MNYT9oPJzEtLSIZIfjazl306k8rOtdulenbKdSfoqmpC9CB
	kEyo2l0m273r3mW9pZXAVhjlqxQ3t5wX4ZFlnFEp4L7wka0wSDq3c4TmLIVMZ51AM1IofF
	I+Xnw3QpjqDoZCtWMc9PbL6FJk0Qaow=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796305677;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=leYbV5o1ElDFCGQFnzT3yyXHQP0ZPRa/lQ/OltpRJKk=;
	b=JJnP/ELCDZ27569vaX8VEdo6QUuRaLJY5qevLTiE5odkE/lHDLM6Y8rsSX3YqPz33s35x1
	OK+cneJMYWHtzkCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ZU6eOUL0;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="JJnP/ELC"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796305677; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=leYbV5o1ElDFCGQFnzT3yyXHQP0ZPRa/lQ/OltpRJKk=;
	b=ZU6eOUL0EoVHWHtaXWwQlc6MNYT9oPJzEtLSIZIfjazl306k8rOtdulenbKdSfoqmpC9CB
	kEyo2l0m273r3mW9pZXAVhjlqxQ3t5wX4ZFlnFEp4L7wka0wSDq3c4TmLIVMZ51AM1IofF
	I+Xnw3QpjqDoZCtWMc9PbL6FJk0Qaow=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796305677;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=leYbV5o1ElDFCGQFnzT3yyXHQP0ZPRa/lQ/OltpRJKk=;
	b=JJnP/ELCDZ27569vaX8VEdo6QUuRaLJY5qevLTiE5odkE/lHDLM6Y8rsSX3YqPz33s35x1
	OK+cneJMYWHtzkCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DA4AF1348F;
	Thu,  3 Dec 2026 13:47:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6lsUKQxzEWuncQAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Thu, 03 Dec 2026 13:47:56 +0000
From: Petr Vorel <pvorel@suse.cz>
To: sreeshankar0910@gmail.com
Cc: abelvesa@kernel.org,
	amitk@kernel.org,
	andersson@kernel.org,
	bmasney+clk@redhat.com,
	conor+dt@kernel.org,
	daniel.lezcano@kernel.org,
	devicetree@vger.kernel.org,
	jbrunet+clk@baylibre.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@gurudas.dev,
	lukasz.luba@arm.com,
	mani@kernel.org,
	rafael@kernel.org,
	robh@kernel.org,
	robimarko@gmail.com,
	rui.zhang@intel.com,
	sboyd@kernel.org,
	thara.gopinath@gmail.com,
	viresh.kumar@linaro.org,
	Petr Vorel <pvorel@suse.cz>
Subject: [PATCH v17 8/8] arm64: dts: qcom: Add SM7250 devicetree file
Date: Thu,  3 Dec 2026 14:47:36 +0100
Message-ID: <20261203134736.254791-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-sm7250-v17-8-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-8-1477c54422e1@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8136C5CE30
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-10.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[26];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_CC(0.00)[kernel.org,redhat.com,vger.kernel.org,baylibre.com,gurudas.dev,arm.com,gmail.com,intel.com,linaro.org,suse.cz];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.cz:email];
	TAGGED_RCPT(0.00)[clk,dt];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.cz:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.51

> ...
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm7250.dtsi
> @@ -0,0 +1,803 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
nit: Maybe this would deserve:
 * Copyright (c) 2019, The Linux Foundation. All rights reserved.
(in the end it's based on the downstream sources, right?)

+ * Copyright (c) 2026, Sreeshankar K <sreeshankar0910@gmail.com>
+ */
...
+	soc: soc@0 {
> +		compatible = "simple-bus";
> +		#address-cells = <2>;
> +		#size-cells = <2>;
> +		ranges = <0 0 0 0 0x10 0>;
> +		dma-ranges = <0 0 0 0 0x10 0>;
> +
> +		gcc: clock-controller@100000 {
> +			compatible = "qcom,gcc-sm7250";
> +			reg = <0x0 0x00100000 0x0 0x1f0000>;
> +			clock-names = "bi_tcxo",
> +				      "bi_tcxo_ao",
> +				      "sleep_clk";
> +			clocks = <&rpmhcc RPMH_CXO_CLK>,
> +				 <&rpmhcc RPMH_CXO_CLK_A>,
> +				 <&sleep_clk>;
> +			power-domains = <&rpmhpd RPMHPD_CX>;
> +			#clock-cells = <1>;
> +			#reset-cells = <1>;
> +			#power-domain-cells = <1>;
> +		};
> +
> +		qupv3_id_1: geniqup@9c0000 {
very nit: shouldn't this be qupv3_id_0 (most of the dtsi files start from zero)

> +			compatible = "qcom,geni-se-qup";
> +			reg = <0x0 0x009c0000 0x0 0x6000>;
> +			clock-names = "m-ahb", "s-ahb";
> +			clocks = <&gcc GCC_QUPV3_WRAP_1_M_AHB_CLK>,
> +				 <&gcc GCC_QUPV3_WRAP_1_S_AHB_CLK>;
> +			#address-cells = <2>;
> +			#size-cells = <2>;
> +			ranges;
> +
> +			uart2: serial@988000 {
> +				compatible = "qcom,geni-debug-uart";
> +				reg = <0 0x00988000 0 0x4000>;
> +				clock-names = "se";
> +				clocks = <&gcc GCC_QUPV3_WRAP1_S2_CLK>;
> +				interrupts = <GIC_SPI 355 IRQ_TYPE_LEVEL_HIGH>;
> +				status = "disabled";
> +			};
> +		};
> ...

Anyway, I got very similar dtsi generated by LLM, LGTM.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr
