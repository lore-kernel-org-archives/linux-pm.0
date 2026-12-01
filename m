Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129983;
	b=wmYYxZBbXsc9FbwVTLI1bKhZG/P2VqlRyXb7xNTR48et4Tm4Dyr0VlP6Ot0pab2xlbbL
	 tv+LujbmtiL3JwoTbear5g682laeSmyjOP8dZHimMQoPhAQdqhIKai9pw9EkiK6oc8vzy
	 L9H9JIoag4UgLq9suk0BQdizdu34ZbmhavUVFPRO+NvzlzWkq86hgC0dG4grXMo7KVbhE
	 Tll+/9w4bLsVI2K89R+mkCJsfJz2/TjG10U+nhECQot4hGkO8TE1PtfHnj1Y10f/FIAGj
	 qClRAsKf9dq0d/oNjFQF6QYR9qHnm1aTTKzkpX++X4CoUXZxa2aE3pU7HylwlAfU70w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129983;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=fDMxULIR6lBuA/CXqU82SWJJoedltSjT5c/pRc/aeGw=;
	b=A2Lwaf1qNMlriTQMOlcLEfm7xZubqydSC4fnmlpQFbnQzVRobd1ruAuNQC5xksWiShLh
	 rV2DW74Tx8O+rORDC724nNEwelCXKgkFEqZmN9krtkIgAB6WHfN7DeveJvtdfFGgTfCdk
	 fL3z/rjpSbKQM6ShpVLS5swGU8KK+CPtEkuyKx7+oX48xymG8GQQiV3XadiMqaS18Bln/
	 ukNAeifRFegxC/IRU3bbTygblxp6tjjHgwy3vWHEW0ar4ZwQHatJzYmBJx5S/Em9xTNZv
	 kWreZr1je5cDr4YxM/cTzRdtcK8/owmxd1vcJxVDgRmfCu6Qpv2pCz45bE3aZEc6rrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=z+KPGn2I;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OyPcZzfn;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=z+KPGn2I;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OyPcZzfn;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E81606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 12:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E81606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=z+KPGn2I;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OyPcZzfn;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=z+KPGn2I;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=OyPcZzfn
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 730191F82A;
	Tue,  1 Dec 2026 12:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796129965; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fDMxULIR6lBuA/CXqU82SWJJoedltSjT5c/pRc/aeGw=;
	b=z+KPGn2ITZfA/VAg9tr9RsgCnhLeXpGg7qGuowi8c3U/31xrukLvkoEXFtlyWGAzf0rAAw
	LncJ41ooFEif5jDY5mkwFIgMbpO8wuKtJCPioBJ2xPzaHsCDGYI8y0PkCnjEBSxOr3CWsy
	P3ts8/KP4o9dbYsSGPhuC5mFNvDRKVU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796129965;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fDMxULIR6lBuA/CXqU82SWJJoedltSjT5c/pRc/aeGw=;
	b=OyPcZzfn0mufvqFORa8xEMWPi6oISLta1YD+XkQDGplNyNMUyCALspbXVe29BKKth6ZZRm
	ig6YvxSADxZZrcDA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=z+KPGn2I;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=OyPcZzfn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796129965; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fDMxULIR6lBuA/CXqU82SWJJoedltSjT5c/pRc/aeGw=;
	b=z+KPGn2ITZfA/VAg9tr9RsgCnhLeXpGg7qGuowi8c3U/31xrukLvkoEXFtlyWGAzf0rAAw
	LncJ41ooFEif5jDY5mkwFIgMbpO8wuKtJCPioBJ2xPzaHsCDGYI8y0PkCnjEBSxOr3CWsy
	P3ts8/KP4o9dbYsSGPhuC5mFNvDRKVU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796129965;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fDMxULIR6lBuA/CXqU82SWJJoedltSjT5c/pRc/aeGw=;
	b=OyPcZzfn0mufvqFORa8xEMWPi6oISLta1YD+XkQDGplNyNMUyCALspbXVe29BKKth6ZZRm
	ig6YvxSADxZZrcDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C1F4A133F6;
	Tue,  1 Dec 2026 12:59:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id dCaLJKzEDmvubgAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Tue, 01 Dec 2026 12:59:24 +0000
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
	krzysztof.kozlowski@oss.qualcomm.com,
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
	taniya.das@oss.qualcomm.com,
	thara.gopinath@gmail.com,
	viresh.kumar@linaro.org,
	Petr Vorel <pvorel@suse.cz>
Subject: Re: [PATCH RESEND v15 1/8] dt-bindings: clock: Add SM7250 global clock controller
Date: Tue,  1 Dec 2026 13:59:20 +0100
Message-ID: <20261201125920.43783-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-sm7250-v15-1-492014ec0a52@gmail.com>
References: <20261126-sm7250-v15-1-492014ec0a52@gmail.com>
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
X-Rspamd-Queue-Id: 730191F82A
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
	RCPT_COUNT_TWELVE(0.00)[28];
	FREEMAIL_TO(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.cz:dkim,suse.cz:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,redhat.com,vger.kernel.org,baylibre.com,oss.qualcomm.com,gurudas.dev,arm.com,gmail.com,intel.com,linaro.org,suse.cz];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TAGGED_RCPT(0.00)[clk,dt];
	DKIM_TRACE(0.00)[suse.cz:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	R_RATELIMIT(0.00)[to_ip_from(RL9hby1rshmenoep4g4mwnfqt6)];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.51

What was the reason to move this to sm8250? Previously in v11 you had it in
qcom,sm6375-gcc.yaml (where was added to SM6375 and SM7150).

From my little understanding wikipedia notes [1] SM7250 (lito) shares a lot
with SM7225 (lagoon). Wouldn't be better to add it to qcom,gcc-sm6350.yaml?
(sm6350.dtsi is used by sm7225.dtsi, OTOH SM7225 is not documented in
qcom,gcc-sm6350.yaml because there is no GCC header and C source for SM7225).

Anyway, the header is very similar to what I was able to generate with help of
LLM from downstream sources and it probably does not matter that much which
yaml file contain it.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr

[1] https://en.wikipedia.org/wiki/List_of_devices_using_Qualcomm_Snapdragon_systems_on_chips#Snapdragon_750G_and_765/765G/768G_5G_(2020)
