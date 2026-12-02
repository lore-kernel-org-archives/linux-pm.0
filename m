Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796197957;
	b=xmFTD1rN1yI6VrZdfp+bebD45H1ww693E0kWgMHDwlbb9znTv2wHgnsqM1+sLcviA6uz
	 PNOlaRMi5gL45ypTIBcF3DrdNOvYCZuXuGoR3R1Q4K+JtMEeP1QaCF5/m+vHO6OFQw3WE
	 3oAvfGLMXHUzIBklYalChDZ45ZCks/XEIMNDOuEv3dVPNfl1jtf3dz1fu0TmUTTdxU0aH
	 HlFfyfMyIEJtGzj7NnA7cjFuhIZ+eqgD9jiOp79KuqB6SzdsU25jwqjU3HRYQ9Cp/0iAP
	 0AUic+TSY+htfhLko9VXIx+mV3EVFuAsKxfaTL/7+USm/oKqIFL1pAzXJ3GB8GpkGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197957;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=MQ7ncocp4L+BuFFGzHGNTJsgzxG+ByA069poR2htCp4=;
	b=t1zvruMZhDE5ad0oiBqzadFYoRMOslSuPO3gVRajXu3KhJd+n2/TbNVnEUa1xhkCekVf
	 0H9NnKvmGieijofC3COGsZ6xWvStwsi/vbCW+R3NZ78264fDwhW6agt8rtRN4K9GmL053
	 j3AsSDB7FIrROevBqEB7JUEHZbjslk73+hHSxLakwcalGEOneKzFW04n/P2feu39j5/5C
	 eo+iNFMkPhiVHcinWhl+94oqpzaY6E2hp6q7EotuB4SV9ZFb4/zAp2YY2zRt0XjId6RKr
	 WARalkojL8ECOxHZPD2jXlECeXc1a9wNxONNwv9GCSW+GWK/WOzVS8wkHGCa5TONvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FKyysEAO;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vk6pLTvE;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FKyysEAO;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vk6pLTvE;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D469A606A32F
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D469A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FKyysEAO;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vk6pLTvE;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=FKyysEAO;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vk6pLTvE
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0E1BE221A3;
	Wed,  2 Dec 2026 07:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796197939; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MQ7ncocp4L+BuFFGzHGNTJsgzxG+ByA069poR2htCp4=;
	b=FKyysEAOiluAj6a0qyVJuRbwwlVh2oPD1g3UEGDZLen7LWMNItA3/tdmDnX/0YMAg1rBFK
	qbcfTZpa6pknySAvQv+fwwORCUxSc3w0v5Tm48VfYD3FpKZb33vMs1JpgeGoJyCnHwpeaF
	HE2JrUnKBE7dEc2IknTHAUvbwur2rzM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796197939;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MQ7ncocp4L+BuFFGzHGNTJsgzxG+ByA069poR2htCp4=;
	b=Vk6pLTvEWuAWajsXLVhTrSonb0UIHAH78skDLQXa9DzdbfbKSMuVt4LZSfys5dbUf5Yp0V
	HNgAY+bxvKHtDICQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796197939; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MQ7ncocp4L+BuFFGzHGNTJsgzxG+ByA069poR2htCp4=;
	b=FKyysEAOiluAj6a0qyVJuRbwwlVh2oPD1g3UEGDZLen7LWMNItA3/tdmDnX/0YMAg1rBFK
	qbcfTZpa6pknySAvQv+fwwORCUxSc3w0v5Tm48VfYD3FpKZb33vMs1JpgeGoJyCnHwpeaF
	HE2JrUnKBE7dEc2IknTHAUvbwur2rzM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796197939;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MQ7ncocp4L+BuFFGzHGNTJsgzxG+ByA069poR2htCp4=;
	b=Vk6pLTvEWuAWajsXLVhTrSonb0UIHAH78skDLQXa9DzdbfbKSMuVt4LZSfys5dbUf5Yp0V
	HNgAY+bxvKHtDICQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 39F361348F;
	Wed,  2 Dec 2026 07:52:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hV3wBDLOD2uXSAAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Wed, 02 Dec 2026 07:52:18 +0000
From: Petr Vorel <pvorel@suse.cz>
To: sreeshankar0910@gmail.com
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	abelvesa@kernel.org,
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
Subject: Re: [PATCH v17 2/8] clk: qcom: Add Global Clock Controller (GCC)
Date: Wed,  2 Dec 2026 08:52:05 +0100
Message-ID: <20261202075205.144762-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-sm7250-v17-2-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-2-1477c54422e1@gmail.com>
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
X-Spamd-Result: default: False [-10.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[27];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[oss.qualcomm.com,kernel.org,redhat.com,vger.kernel.org,baylibre.com,gurudas.dev,arm.com,gmail.com,intel.com,linaro.org,suse.cz];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email,checkpatch.pl:url];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[clk,dt];
	R_RATELIMIT(0.00)[to_ip_from(RLm6st7xr7wozumjanhgxrzyza)];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.30
X-Spam-Level: 
X-Spam-Flag: NO

I was able to generate similar code from downstream sources with LLM help.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

> 
> Add support for the global clock controller found on SM7250
> based devices.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---
>  drivers/clk/qcom/Kconfig      |   10 +
>  drivers/clk/qcom/Makefile     |    1 +
>  drivers/clk/qcom/gcc-sm7250.c | 2278 +++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 2289 insertions(+)

...
> +static struct clk_rcg2 gcc_sdcc1_apps_clk_src = {
> +	.cmd_rcgr = 0x26024,
> +	.mnd_width = 8,
> +	.hid_width = 5,
> +	.parent_map = gcc_parent_map_3,
> +	.freq_tbl = ftbl_gcc_sdcc1_apps_clk_src,
> +	.clkr.hw.init = &(const struct clk_init_data){
> +		.name = "gcc_sdcc1_apps_clk_src",
> +		.parent_data = gcc_parent_data_3,
> +		.num_parents = ARRAY_SIZE(gcc_parent_data_3),
> +		.flags = CLK_OPS_PARENT_ENABLE,
> +		.ops = &clk_rcg2_floor_ops,
> +	},
> +};
> +
> +
nit: here is extra blank line. Reported by checkpatch.pl (always worth to run
before posting).

./scripts/checkpatch.pl --strict -f --terse --no-summary drivers/clk/qcom/gcc-sm7250.c
drivers/clk/qcom/gcc-sm7250.c:525: CHECK: Please don't use multiple blank lines

> +static const struct freq_tbl ftbl_gcc_sdcc1_ice_core_clk_src[] = {
> +	F(100000000, P_GPLL0_OUT_EVEN, 3, 0, 0),
> +	F(150000000, P_GPLL0_OUT_MAIN, 4, 0, 0),
> +	F(300000000, P_GPLL0_OUT_MAIN, 2, 0, 0),
> +	{ }
> +};
...

> +static int gcc_sm7250_probe(struct platform_device *pdev)
> +{
> +	return qcom_cc_probe(pdev, &gcc_sm7250_desc);
The only significant difference is the probe function.  It disables the GPLL0
active input and keeps some clocks always on (various camera or audio) and then
use qcom_cc_really_probe(). This is similar to some of other sm[78] clocks. But
I see you already use struct qcom_cc_driver_data members .clk_cbcrs and
.num_clk_cbcrs i.e. modernized code, similarly to 361b375a4bb17 ("clk: qcom:
gcc-sm8250: Use common clock controller probe data") merged in v7.4-rc1 in
4517b5a6c8745 ("Merge tag 'clk-for-linus' of
git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux")

And you keep on 3 more clocks (GCC_NPU_CFG_AHB_CLK, GCC_SYS_NOC_CPUSS_AHB_CLK,
GCC_NPU_BWMON_CFG_AHB_CLK), which is probably correct.

...
+static const struct of_device_id gcc_sm7250_match_table[] = {
+	{ .compatible = "qcom,gcc-sm7250" },
+	{ }
+};

Maybe this would be worth to change to "qcom,sm7250-gcc". In the past [1] I
asked Dmitry about preferred header files pattern, so it might not apply to
actual .compatible value, but looking at gcc-sm8750.c (new one, has
"qcom,sm8750-gcc") or gcc-sm8450.c (which has older .compatible
"qcom,gcc-sm8450" and 3 years later added "qcom,sm8475-gcc") => both follow
pattern of "gcc" being after SoC (not before).

Kind regards,
Petr

[1] https://lore.kernel.org/linux-arm-msm/jioy2avjhyo2g7m6igrr3opikbnpp32heucpamiebqbx3udvlj@itrwcbog2m5w/

> +		.of_match_table = gcc_sm7250_match_table,
> +	},
> +};
> +
> +static int __init gcc_sm7250_init(void)
> +{
> +	return platform_driver_register(&gcc_sm7250_driver);
> +}
> +subsys_initcall(gcc_sm7250_init);
> +
> +static void __exit gcc_sm7250_exit(void)
> +{
> +	platform_driver_unregister(&gcc_sm7250_driver);
> +}
> +module_exit(gcc_sm7250_exit);
> +
> +MODULE_DESCRIPTION("QTI GCC SM7250 Driver");
> +MODULE_LICENSE("GPL");
