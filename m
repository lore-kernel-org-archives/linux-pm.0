Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297225;
	b=13TBhlTU6yWj9qsDTzLJ+V27qY+aGbE8luiVS5tPLUO6eRoWgbRJIRhfYCfGpqOtOEaw
	 WwCIMLctmsRGYBYVG2Hmlr07Fa5Dw6W994i3f+5+n3dZyk8TpntzOSAOfBNik2uLuv+zb
	 y3RJ+7xgA+g2ynUQEYB/mVMwkE65u/DUurwCtsoJPNJP4/iwl787Q52H5Mhn788V72PYU
	 2N6QWHbWct1VoCHBve5H0iQOObGyZUswjSbMQmttHWwq1XvTmqLSvvNScRlJAv1mDjhJp
	 wJMaoLF94pdy9PF1iXBSgFgvyNzwdUs4SmIRkhbcLHIZCgDJpLIl0WGDSoc8I8zemrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297225;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=3XrMfro+DNuRGyamYF0gcD8b/DUmQDNOsD53KZeRw5k=;
	b=4XuYsrWydX5tVsh4FAfYs0JcXfEZo/pv4IbIGHgHFqgOegRCAqnWO4MwqABF9Vyx55Ld
	 uv4311IsMV6kJtUuhYrQ5bvtCDSryKhmkHwiDKhH/LZyxP4DCsANGR9xkSLKB+WW/Vvsy
	 kQQMPR1mtScKLt4/vpu1q8gtTl4E4lF9ADt3NiADPhTZk62WBSK9u1+KFLV9uomkF7Ypk
	 azAXst1gaG28V0VH/2pIwoJUXx7zMwWYgW3aAiR7IfOCowI/qSbSmoA5knU6DrWa68g+j
	 iPMLjnkUQDz7IzAPdW8hwBv6B9ZwpCq0VAMKKwCm46eH+HTcUQuQx+U4omER1napkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="ehjq/OBV";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uL4mqYyr;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="ehjq/OBV";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uL4mqYyr;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9976A606A322
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 11:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9976A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ehjq/OBV;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uL4mqYyr;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ehjq/OBV;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uL4mqYyr
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 45C6B34514;
	Thu,  3 Dec 2026 11:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796297208; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XrMfro+DNuRGyamYF0gcD8b/DUmQDNOsD53KZeRw5k=;
	b=ehjq/OBVqLq6pHz00MFsOcn0IStsor9Q2eiknVl6vXL3VFVONw5/fFBZ5b64fysXzuQnbd
	+xYKmqudZ4GL1b1JKrvw2gFmltj4EmK24BtHt+P4kAizbGj/rtKLcQ7K+Z9+bRyMrTVxey
	c4GUkCYumDZkAI+3vvKXefNPvtUnRXg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796297208;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XrMfro+DNuRGyamYF0gcD8b/DUmQDNOsD53KZeRw5k=;
	b=uL4mqYyr2dV7xQuN3CuhXTYQHFPV02LB55iRyRdYVZP5TTr3kUVwWv56Aahj8n3kk81MrZ
	RdgKe3OX5GMZmhAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="ehjq/OBV";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=uL4mqYyr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796297208; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XrMfro+DNuRGyamYF0gcD8b/DUmQDNOsD53KZeRw5k=;
	b=ehjq/OBVqLq6pHz00MFsOcn0IStsor9Q2eiknVl6vXL3VFVONw5/fFBZ5b64fysXzuQnbd
	+xYKmqudZ4GL1b1JKrvw2gFmltj4EmK24BtHt+P4kAizbGj/rtKLcQ7K+Z9+bRyMrTVxey
	c4GUkCYumDZkAI+3vvKXefNPvtUnRXg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796297208;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3XrMfro+DNuRGyamYF0gcD8b/DUmQDNOsD53KZeRw5k=;
	b=uL4mqYyr2dV7xQuN3CuhXTYQHFPV02LB55iRyRdYVZP5TTr3kUVwWv56Aahj8n3kk81MrZ
	RdgKe3OX5GMZmhAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9F37F1348F;
	Thu,  3 Dec 2026 11:26:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id JJ1aGvdREWsNXQAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Thu, 03 Dec 2026 11:26:47 +0000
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
	thara.gopinath@gmail.com,
	viresh.kumar@linaro.org,
	Petr Vorel <pvorel@suse.cz>
Subject: Re: [PATCH v17 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
Date: Thu,  3 Dec 2026 12:26:45 +0100
Message-ID: <20261203112645.233048-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-sm7250-v17-7-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-7-1477c54422e1@gmail.com>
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
X-Rspamd-Queue-Id: 45C6B34514
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-10.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[27];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_CC(0.00)[kernel.org,redhat.com,vger.kernel.org,baylibre.com,oss.qualcomm.com,gurudas.dev,arm.com,gmail.com,intel.com,linaro.org,suse.cz];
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

Acked-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr

>      then:
>        properties:
> 
