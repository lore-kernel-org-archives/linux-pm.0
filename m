Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060004;
	b=qRN/1GrcNv9yvyBGpPYAcRnkuLQEWvSqKKh6M7Y4dBlqh9HBbngnbhXlMJYy5jZJOy0U
	 IX0ayiQO4BAvGh2bX2dq7rAHgbv2WSaNQsqnuSqTItNq3pyTDxvQTEJhzuuGDQKbROmKE
	 VlmOBCZYlyRYwfuPY/FG0MCja3Se8Trlvtiv4SA5F83iPpzYdh9AKKAin3l6rDxvm1bH9
	 v0kViAwLGozV1w7d2MJkv25ETLl4KUHoD67/eOd7fox/1qFb7ICwE98y64qH+OI5NXVS0
	 62ejZHt3IKQ77zCy/MfqDhfQn71kYPCFtbnNT6H6sa4fePYlX1DmsvjwNtltuxhkMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060004;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/gkj6PcHwugDP5UmiXWYboSdrp2rvzzXj/EseElgX9k=;
	b=HGQWJhj36vCHr9ucXuaZjyhj/N3PIn84fPmRrBMLtuw8ZmJ1kO1AvRCyg7jbQYa9dKO9
	 Joqkv2/mmq/CV3wqftgRQtaPiWrRdj1urB28fD0JLhoZxoiiulo/gV0ONmnTmABxA7zL3
	 ykw51RXJRqPr5wwoSb7IEkbC9nn9IQ08phuuMZR8b529qIfB/bMHLGVApe0C6TmADgw4P
	 G0aiTAbuKDFKgZ9p03yNObG+jGpOkach381V3/mNLlUPvk6/MRGsKQmVty2fGvFS1ZYTT
	 DxDPRGMIpgWClVnXK9maLzIPFIhx1nz8D0bxf1CG86lv9fvtgiPifj7rI1Gj9ymxk0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="adadGq/o";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F571606A333;
	Wed, 23 Dec 2026 21:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F571606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=adadGq/o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798060003; x=1829596003;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/gkj6PcHwugDP5UmiXWYboSdrp2rvzzXj/EseElgX9k=;
  b=adadGq/o8aNLegHZaUkfTj+w3CRNCNEtw85Ycl2K7wMZj5ifvxz4u+HN
   Jx0yYESNpIkBfdALOevzSxE3YWonJxw2cSftu/n0tWsuv23I9VGRjc2k6
   pGsStKG/zBmzvn/bJxf2IRev6ZQlcs+mKO1MH8AdUrHlv6MBd9jq9gYdd
   K3QkiaFg54n81Ep+SxdXnYFX97NSgZv63KHN+KNhYpvTH7+KNG9Cctk0a
   IdwEfJTPqyLXRsvljXWUCPgEX3fJOZeBBnEhWzUBGPCbqEd9wMrfIy7cz
   rUFjiHkGC7tRma6T9qoQ4gu6xBqwvNfHTvGeoJr7SEBzrMqmF+t2mXAuL
   A==;
X-CSE-ConnectionGUID: N9dsxX4WS7iIOb+LKHNtdw==
X-CSE-MsgGUID: nl1ZYk8KS7iHvduwcslapg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7064937"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7064937"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 13:06:43 -0800
X-CSE-ConnectionGUID: TVStX+w6SGine63FQAkDsA==
X-CSE-MsgGUID: pr1zp4SBRdmWlXEZvl/z8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19141486"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 13:06:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgTXg-000000001TP-07XI;
	Wed, 23 Dec 2026 21:06:36 +0000
Date: Wed, 23 Dec 2026 22:06:16 +0100
From: kernel test robot <lkp@intel.com>
To: Robert Marko <robimarko@gmail.com>, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org,
	viresh.kumar@linaro.org, zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Robert Marko <robimarko@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
	Konrad Dybcio <konrad.dybcio@linaro.org>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: Re: [PATCH v2 2/6] pmdomain: qcom: add CPRv4 power domain driver for
 IPQ8074
Message-ID: <20261223215718.NUrEVVR9-lkp@intel.com>
References: <20261222191825.1086039-3-robimarko@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222191825.1086039-3-robimarko@gmail.com>

Hi Robert,

kernel test robot noticed the following build errors:

[auto build test ERROR on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Robert-Marko/dt-bindings-power-document-Qualcomm-CPRv4/20261222-201704
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261222191825.1086039-3-robimarko%40gmail.com
patch subject: [PATCH v2 2/6] pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261223/20261223215718.NUrEVVR9-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223215718.NUrEVVR9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223215718.NUrEVVR9-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from ./arch/sh/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/kernel.h:26,
                    from include/linux/clk.h:13,
                    from drivers/pmdomain/qcom/cpr4.c:10:
   drivers/pmdomain/qcom/cpr4.c: In function 'cpr_configure':
   include/asm-generic/div64.h:183:35: warning: comparison of distinct pointer types lacks a cast [-Wcompare-distinct-pointer-types]
     183 |         (void)(((typeof((n)) *)0) == ((uint64_t *)0));  \
         |                                   ^~
   drivers/pmdomain/qcom/cpr4.c:1078:9: note: in expansion of macro 'do_div'
    1078 |         do_div(drv->gcnt, 1000);
         |         ^~~~~~
   In file included from include/linux/build_bug.h:5,
                    from include/linux/bits.h:30,
                    from include/linux/bitops.h:6,
                    from drivers/pmdomain/qcom/cpr4.c:9:
>> include/asm-generic/div64.h:195:32: warning: right shift count >= width of type [-Wshift-count-overflow]
     195 |         } else if (likely(((n) >> 32) == 0)) {          \
         |                                ^~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   drivers/pmdomain/qcom/cpr4.c:1078:9: note: in expansion of macro 'do_div'
    1078 |         do_div(drv->gcnt, 1000);
         |         ^~~~~~
>> include/asm-generic/div64.h:199:36: error: passing argument 1 of '__div64_32' from incompatible pointer type [-Wincompatible-pointer-types]
     199 |                 __rem = __div64_32(&(n), __base);       \
         |                                    ^~~~
         |                                    |
         |                                    u32 * {aka unsigned int *}
   drivers/pmdomain/qcom/cpr4.c:1078:9: note: in expansion of macro 'do_div'
    1078 |         do_div(drv->gcnt, 1000);
         |         ^~~~~~
   include/asm-generic/div64.h:174:38: note: expected 'uint64_t *' {aka 'long long unsigned int *'} but argument is of type 'u32 *' {aka 'unsigned int *'}
     174 | extern uint32_t __div64_32(uint64_t *dividend, uint32_t divisor);
         |                            ~~~~~~~~~~^~~~~~~~
   include/asm-generic/div64.h:183:35: warning: comparison of distinct pointer types lacks a cast [-Wcompare-distinct-pointer-types]
     183 |         (void)(((typeof((n)) *)0) == ((uint64_t *)0));  \
         |                                   ^~
   drivers/pmdomain/qcom/cpr4.c:1082:9: note: in expansion of macro 'do_div'
    1082 |         do_div(val, 1000);
         |         ^~~~~~
>> include/asm-generic/div64.h:195:32: warning: right shift count >= width of type [-Wshift-count-overflow]
     195 |         } else if (likely(((n) >> 32) == 0)) {          \
         |                                ^~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   drivers/pmdomain/qcom/cpr4.c:1082:9: note: in expansion of macro 'do_div'
    1082 |         do_div(val, 1000);
         |         ^~~~~~
>> include/asm-generic/div64.h:199:36: error: passing argument 1 of '__div64_32' from incompatible pointer type [-Wincompatible-pointer-types]
     199 |                 __rem = __div64_32(&(n), __base);       \
         |                                    ^~~~
         |                                    |
         |                                    u32 * {aka unsigned int *}
   drivers/pmdomain/qcom/cpr4.c:1082:9: note: in expansion of macro 'do_div'
    1082 |         do_div(val, 1000);
         |         ^~~~~~
   include/asm-generic/div64.h:174:38: note: expected 'uint64_t *' {aka 'long long unsigned int *'} but argument is of type 'u32 *' {aka 'unsigned int *'}
     174 | extern uint32_t __div64_32(uint64_t *dividend, uint32_t divisor);
         |                            ~~~~~~~~~~^~~~~~~~
   drivers/pmdomain/qcom/cpr4.c: In function 'cpr4_corner_init':
>> drivers/pmdomain/qcom/cpr4.c:1362:13: warning: variable 'ring_osc_mask' set but not used [-Wunused-but-set-variable=]
    1362 |         u32 ring_osc_mask = CPR4_RO_MASK, min_quotient = U32_MAX;
         |             ^~~~~~~~~~~~~
   drivers/pmdomain/qcom/cpr4.c: In function 'cpr4_init_parameters':
   include/asm-generic/div64.h:183:35: warning: comparison of distinct pointer types lacks a cast [-Wcompare-distinct-pointer-types]
     183 |         (void)(((typeof((n)) *)0) == ((uint64_t *)0));  \
         |                                   ^~
   drivers/pmdomain/qcom/cpr4.c:1556:9: note: in expansion of macro 'do_div'
    1556 |         do_div(drv->ref_clk_khz, 1000);
         |         ^~~~~~
>> include/asm-generic/div64.h:195:32: warning: right shift count >= width of type [-Wshift-count-overflow]
     195 |         } else if (likely(((n) >> 32) == 0)) {          \
         |                                ^~
   include/linux/compiler.h:76:45: note: in definition of macro 'likely'
      76 | # define likely(x)      __builtin_expect(!!(x), 1)
         |                                             ^
   drivers/pmdomain/qcom/cpr4.c:1556:9: note: in expansion of macro 'do_div'
    1556 |         do_div(drv->ref_clk_khz, 1000);
         |         ^~~~~~
>> include/asm-generic/div64.h:199:36: error: passing argument 1 of '__div64_32' from incompatible pointer type [-Wincompatible-pointer-types]
     199 |                 __rem = __div64_32(&(n), __base);       \
         |                                    ^~~~
         |                                    |
         |                                    unsigned int *
   drivers/pmdomain/qcom/cpr4.c:1556:9: note: in expansion of macro 'do_div'
    1556 |         do_div(drv->ref_clk_khz, 1000);
         |         ^~~~~~
   include/asm-generic/div64.h:174:38: note: expected 'uint64_t *' {aka 'long long unsigned int *'} but argument is of type 'unsigned int *'
     174 | extern uint32_t __div64_32(uint64_t *dividend, uint32_t divisor);
         |                            ~~~~~~~~~~^~~~~~~~


vim +/ring_osc_mask +1362 drivers/pmdomain/qcom/cpr4.c

  1337	
  1338	/**
  1339	 * cpr4_corner_init() - Calculate and set-up corners for the CPR HW
  1340	 * @thread: Structure holding CPR thread-specific parameters
  1341	 *
  1342	 * This function calculates all the corner parameters by comparing
  1343	 * and interpolating the values read from the various set-points
  1344	 * read from the fuses (also called "fuse corners") to generate and
  1345	 * program to the CPR a lookup table that describes each voltage
  1346	 * step, mapped to a performance level (or corner number).
  1347	 *
  1348	 * Return: Zero for success, negative number on error
  1349	 */
  1350	static int cpr4_corner_init(struct cpr_thread *thread, struct device *cpu_dev)
  1351	{
  1352		struct cpr_drv *drv = thread->drv;
  1353		const struct cpr_desc *desc = drv->desc;
  1354		const struct cpr_thread_desc *tdesc = thread->desc;
  1355		int i, level;
  1356		unsigned int fnum;
  1357		const struct fuse_corner_data *fdata;
  1358		struct fuse_corner *fuse, *prev_fuse;
  1359		struct corner *corner, *prev_corner, *end;
  1360		struct corner_data *cdata __free(kfree) = NULL;
  1361		struct dev_pm_opp *opp;
> 1362		u32 ring_osc_mask = CPR4_RO_MASK, min_quotient = U32_MAX;
  1363		u64 freq;
  1364	
  1365		if (thread->num_corners > tdesc->num_corner_levels)
  1366			return dev_err_probe(drv->dev, -EINVAL,
  1367					     "too many CPR performance levels\n");
  1368	
  1369		corner = thread->corners;
  1370		prev_corner = &thread->corners[0];
  1371	
  1372		cdata = kcalloc(thread->num_corners, sizeof(*cdata), GFP_KERNEL);
  1373		if (!cdata)
  1374			return -ENOMEM;
  1375	
  1376		/*
  1377		 * Interpolate towards the frequency a fuse corner was characterised
  1378		 * at, also on a variant that does not run that frequency.
  1379		 */
  1380		for (i = 0; i < tdesc->num_fuse_corners; i++)
  1381			thread->fuse_corners[i].max_freq =
  1382				tdesc->fuse_corner_data[i].max_freq;
  1383	
  1384		for (level = 1; level <= thread->num_corners; level++) {
  1385			opp = dev_pm_opp_find_level_exact(&thread->pd.dev, level);
  1386			if (IS_ERR(opp))
  1387				return -EINVAL;
  1388	
  1389			fnum = tdesc->fuse_corner_map[level - 1];
  1390	
  1391			freq = cpr_get_opp_hz_for_req(opp, cpu_dev, drv->supported_hw);
  1392			if (!freq) {
  1393				thread->num_corners = level - 1;
  1394				dev_pm_opp_put(opp);
  1395				break;
  1396			}
  1397	
  1398			cdata[level - 1].fuse_corner = fnum;
  1399			cdata[level - 1].freq = freq;
  1400	
  1401			fuse = &thread->fuse_corners[fnum];
  1402			dev_dbg(drv->dev, "freq: %llu level: %u fuse level: %u\n",
  1403				freq, dev_pm_opp_get_level(opp) - 1, fnum);
  1404			if (freq > fuse->max_freq)
  1405				fuse->max_freq = freq;
  1406			dev_pm_opp_put(opp);
  1407	
  1408			/*
  1409			 * Make sure that the frequencies in the table are in ascending
  1410			 * order, as this is critical for the algorithm to work.
  1411			 */
  1412			if (level > 1 && cdata[level - 2].freq > freq) {
  1413				dev_err(drv->dev, "Frequency table not in ascending order.\n");
  1414				return -EINVAL;
  1415			}
  1416		}
  1417	
  1418		if (thread->num_corners < 2) {
  1419			dev_err(drv->dev, "need at least 2 OPPs to use CPR\n");
  1420			return -EINVAL;
  1421		}
  1422	
  1423		end = &thread->corners[thread->num_corners - 1];
  1424	
  1425		/*
  1426		 * Interpolate each corner's open-loop voltage and target quotient
  1427		 * between the fuse corner below it and its own fuse corner:
  1428		 *
  1429		 *     +                           +
  1430		 *     |                         v |
  1431		 *   q |           f c           o |           f c
  1432		 *   u |         c               l |         c
  1433		 *   o |       f                 t |       f
  1434		 *   t |     c                   a |     c
  1435		 *     | c f                     g | c f
  1436		 *     |                         e |
  1437		 *     +---------------            +----------------
  1438		 *       0 1 2 3 4 5 6               0 1 2 3 4 5 6
  1439		 *          corner                      corner
  1440		 *
  1441		 *    c = corner
  1442		 *    f = fuse corner
  1443		 *
  1444		 */
  1445		for (i = 0; corner <= end; corner++, i++) {
  1446			int prev_quot;
  1447	
  1448			fnum = cdata[i].fuse_corner;
  1449			fdata = &tdesc->fuse_corner_data[fnum];
  1450			fuse = &thread->fuse_corners[fnum];
  1451			ring_osc_mask &= (u16)(~BIT(fuse->ring_osc_idx));
  1452			if (fnum)
  1453				prev_fuse = &thread->fuse_corners[fnum - 1];
  1454			else
  1455				prev_fuse = NULL;
  1456	
  1457			corner->fuse_corner = fuse;
  1458			corner->freq = cdata[i].freq;
  1459			corner->uV = fuse->uV;
  1460	
  1461			if (prev_fuse) {
  1462				corner->quot_adjust = cpr_quot_adjust(corner);
  1463	
  1464				/*
  1465				 * Do not let the target quotient of a ring oscillator
  1466				 * fall below that of the previous corner. Quotients of
  1467				 * different ring oscillators are not comparable.
  1468				 */
  1469				prev_quot = prev_corner->fuse_corner->quot;
  1470				prev_quot -= prev_corner->quot_adjust;
  1471				if (prev_corner->fuse_corner->ring_osc_idx ==
  1472				    fuse->ring_osc_idx &&
  1473				    fuse->quot - corner->quot_adjust < prev_quot) {
  1474					int new_adj = fuse->quot - prev_quot;
  1475	
  1476					dev_vdbg(drv->dev, "Monotonic increase forced: %d->%d\n",
  1477						 corner->quot_adjust, new_adj);
  1478					corner->quot_adjust = new_adj;
  1479				}
  1480	
  1481				corner->uV = cpr_interpolate(corner, drv->vreg_step);
  1482			}
  1483			/* Negative fuse quotients are nonsense. */
  1484			if (fuse->quot < corner->quot_adjust)
  1485				return -EINVAL;
  1486	
  1487			min_quotient = min(min_quotient,
  1488					   (u32)(fuse->quot - corner->quot_adjust));
  1489	
  1490			corner->max_uV = fuse->max_uV;
  1491			if (desc->corner_max_uV)
  1492				corner->max_uV = min_t(int, corner->max_uV,
  1493							 desc->corner_max_uV[i]);
  1494			corner->min_uV = fuse->min_uV;
  1495			if (desc->corner_min_uV)
  1496				corner->min_uV = max_t(int, corner->min_uV,
  1497							 desc->corner_min_uV[i]);
  1498			corner->uV = clamp(corner->uV, corner->min_uV, corner->max_uV);
  1499			dev_vdbg(drv->dev, "Clamped after interpolation: [%d %d %d]\n",
  1500				 corner->min_uV, corner->uV, corner->max_uV);
  1501	
  1502			/* Make sure that we scale monotonically here, too. */
  1503			if (corner->uV < prev_corner->uV)
  1504				corner->uV = prev_corner->uV;
  1505	
  1506			corner->last_uV = corner->uV;
  1507	
  1508			/* The open-loop voltage is the ceiling of the closed loop. */
  1509			if (desc->reduce_to_corner_uV && corner->uV < corner->max_uV)
  1510				corner->max_uV = corner->uV;
  1511	
  1512			if (fdata->range_uV)
  1513				corner->min_uV = max(corner->max_uV - fdata->range_uV,
  1514						     corner->min_uV);
  1515	
  1516			if (corner->min_uV > corner->max_uV)
  1517				return -EINVAL;
  1518			corner->uV = clamp(corner->uV, corner->min_uV,
  1519					   corner->max_uV);
  1520			/* Without the loop, the corner runs at its open-loop voltage. */
  1521			if (drv->loop_disabled) {
  1522				corner->min_uV = corner->uV;
  1523				corner->max_uV = corner->uV;
  1524			}
  1525			corner->last_uV = corner->uV;
  1526	
  1527			prev_corner = corner;
  1528			dev_dbg(drv->dev, "corner %d: [%d %d %d] quot %d\n", i,
  1529				corner->min_uV, corner->uV, corner->max_uV,
  1530				fuse->quot - corner->quot_adjust);
  1531		}
  1532	
  1533		return 0;
  1534	}
  1535	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
